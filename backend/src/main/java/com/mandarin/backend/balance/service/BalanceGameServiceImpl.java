package com.mandarin.backend.balance.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.mandarin.backend.balance.dto.*;
import com.mandarin.backend.balance.entity.BalanceGame;
import com.mandarin.backend.balance.entity.BalanceVote;
import com.mandarin.backend.balance.prompt.BalanceGamePromptFactory;
import com.mandarin.backend.balance.rag.BalanceGameRagService;
import com.mandarin.backend.balance.repository.BalanceGameRedisRepository;
import com.mandarin.backend.balance.repository.BalanceGameRepository;
import com.mandarin.backend.balance.repository.BalanceVoteRepository;
import com.mandarin.backend.common.ai.llm.dto.ChatMessageDto;
import com.mandarin.backend.common.ai.llm.service.LlmService;
import com.mandarin.backend.community.entity.Category;
import com.mandarin.backend.community.entity.Post;
import com.mandarin.backend.community.entity.PostStatus;
import com.mandarin.backend.community.repository.CategoryRepository;
import com.mandarin.backend.community.repository.PostRepository;
import com.mandarin.backend.kbo.entity.KboPlayer;
import com.mandarin.backend.notification.dto.NotificationEvent;
import com.mandarin.backend.notification.entity.NotificationType;
import com.mandarin.backend.notification.producer.NotificationProducer;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.OffsetDateTime;
import java.util.*;

@Slf4j
@Service
@RequiredArgsConstructor
public class BalanceGameServiceImpl implements BalanceGameService {

    private static final Long SYSTEM_USER_ID = 1L;
    private static final String BALANCE_GAME_CATEGORY = "밸런스게임";
    private static final String RAG_TEAM = "KIA 타이거즈";
    private static final String RAG_TOPIC = "KIA 타이거즈 1군 선수로 만드는 오늘의 밸런스 게임";

    private final LlmService llmService;
    private final ObjectMapper objectMapper;
    private final BalanceGameRagService balanceGameRagService;
    private final BalanceGameRepository balanceGameRepository;
    private final BalanceVoteRepository balanceVoteRepository;
    private final BalanceGameRedisRepository balanceGameRedisRepository;
    private final PostRepository postRepository;
    private final CategoryRepository categoryRepository;
    private final NotificationProducer notificationProducer;

    @Override
    @Transactional
    public void generateDailyGame() {
        List<KboPlayer> retrievedPlayers = balanceGameRagService.retrievePlayers(RAG_TEAM, RAG_TOPIC, 16);
        if (retrievedPlayers.isEmpty()) {
            log.warn("[BALANCE-GAME] No active KBO players found for RAG. team={}", RAG_TEAM);
            return;
        }

        List<String> similarQuestions = balanceGameRagService.findSimilarQuestions(RAG_TOPIC, 5);
        Set<String> allowedPlayerNames = retrievedPlayers.stream()
                .map(KboPlayer::getName)
                .collect(java.util.stream.Collectors.toSet());

        List<ChatMessageDto> messages = BalanceGamePromptFactory.build(retrievedPlayers, similarQuestions);
        String raw = llmService.chat(messages);

        List<ParsedGame> parsedGames = parseGamesFromLlm(raw);
        parsedGames = parsedGames.stream()
                .filter(game -> usesOnlyAllowedPlayers(game, allowedPlayerNames))
                .toList();
        if (parsedGames.isEmpty()) {
            log.warn("[BALANCE-GAME] LLM returned no valid RAG-grounded games. raw={}", raw);
            return;
        }

        List<BalanceGame> previousGames = balanceGameRepository.findActiveGames();
        for (BalanceGame game : previousGames) {
            game.expire();
            sendBalanceResultNotifications(game);
        }
        balanceGameRepository.saveAll(previousGames);

        Category category = categoryRepository.findByName(BALANCE_GAME_CATEGORY)
                .orElseThrow(() -> new IllegalStateException("밸런스게임 카테고리가 존재하지 않습니다."));

        OffsetDateTime expiredAt = OffsetDateTime.now().plusDays(1);

        balanceGameRedisRepository.clearAll();
        for (ParsedGame parsed : parsedGames) {
            Post post = Post.of(SYSTEM_USER_ID, category, parsed.question, parsed.question, PostStatus.ACTIVE);
            postRepository.save(post);

            BalanceGame game = BalanceGame.of(post, parsed.question, parsed.optionA, parsed.optionB, expiredAt);
            balanceGameRepository.save(game);
            balanceGameRagService.saveGameEmbedding(game);

            balanceGameRedisRepository.saveGame(
                    game.getPostId(), game.getQuestion(),
                    game.getOptionA(), game.getOptionB(), expiredAt
            );
        }
        log.info("[BALANCE-GAME] Generated {} new balance games", parsedGames.size());
    }

    @Override
    @Transactional(readOnly = true)
    public BalanceGameActiveResponse getActiveGames(Long userId) {
        List<BalanceGameResponse> responses = new ArrayList<>();

        if (balanceGameRedisRepository.hasActiveGames()) {
            Set<String> ids = balanceGameRedisRepository.getActiveGameIds();
            for (String idStr : ids) {
                Long postId = Long.parseLong(idStr);
                Map<Object, Object> info = balanceGameRedisRepository.getGameInfo(postId);
                if (info.isEmpty()) continue;

                long countA = balanceGameRedisRepository.getVoteCount(postId, "A");
                long countB = balanceGameRedisRepository.getVoteCount(postId, "B");

                String myChoice = null;
                if (userId != null) {
                    myChoice = balanceGameRedisRepository.getUserChoice(postId, userId);
                }

                OffsetDateTime expiredAt = null;
                String expiredAtStr = (String) info.get("expiredAt");
                if (expiredAtStr != null) {
                    expiredAt = OffsetDateTime.parse(expiredAtStr);
                }

                responses.add(new BalanceGameResponse(
                        postId,
                        (String) info.get("question"),
                        (String) info.get("optionA"),
                        (String) info.get("optionB"),
                        countA, countB, myChoice, expiredAt
                ));
            }
        } else {
            List<BalanceGame> activeGames = balanceGameRepository.findActiveGames();
            for (BalanceGame game : activeGames) {
                long countA = 0;
                long countB = 0;
                List<Object[]> counts = balanceVoteRepository.countByPostIdGroupByChoice(game.getPostId());
                for (Object[] row : counts) {
                    String choice = (String) row[0];
                    Long cnt = (Long) row[1];
                    if ("A".equals(choice)) countA = cnt;
                    else if ("B".equals(choice)) countB = cnt;
                }

                String myChoice = null;
                if (userId != null) {
                    myChoice = balanceVoteRepository.findByPostIdAndUserId(game.getPostId(), userId)
                            .map(BalanceVote::getChoice)
                            .orElse(null);
                }

                responses.add(BalanceGameResponse.of(game, countA, countB, myChoice));

                balanceGameRedisRepository.saveGame(
                        game.getPostId(), game.getQuestion(),
                        game.getOptionA(), game.getOptionB(), game.getExpiredAt()
                );
            }
        }

        responses.sort(Comparator.comparing(BalanceGameResponse::getPostId));
        return BalanceGameActiveResponse.of(responses);
    }

    @Override
    @Transactional
    public BalanceVoteResponse vote(Long userId, Long postId, BalanceVoteRequest request) {
        String choice = request.getChoice();
        if (choice == null || (!"A".equals(choice) && !"B".equals(choice))) {
            throw new IllegalArgumentException("choice는 A 또는 B만 가능합니다.");
        }

        BalanceGame game = balanceGameRepository.findById(postId)
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 밸런스 게임입니다."));
        if (game.getExpiredAt() != null && game.getExpiredAt().isBefore(OffsetDateTime.now())) {
            throw new IllegalArgumentException("만료된 밸런스 게임입니다.");
        }

        String existingChoice = balanceGameRedisRepository.getUserChoice(postId, userId);
        if (existingChoice != null) {
            throw new IllegalStateException("이미 투표한 밸런스 게임입니다.");
        }

        if (balanceVoteRepository.existsByPostIdAndUserId(postId, userId)) {
            throw new IllegalStateException("이미 투표한 밸런스 게임입니다.");
        }

        BalanceVote vote = BalanceVote.of(postId, userId, choice);
        balanceVoteRepository.save(vote);

        balanceGameRedisRepository.recordVote(postId, userId, choice);

        long countA = balanceGameRedisRepository.getVoteCount(postId, "A");
        long countB = balanceGameRedisRepository.getVoteCount(postId, "B");

        return new BalanceVoteResponse(postId, choice, countA, countB);
    }

    private void sendBalanceResultNotifications(BalanceGame game) {
        List<Long> voterIds = balanceVoteRepository.findUserIdsByPostId(game.getPostId());
        String message = "밸런스 게임 '" + game.getQuestion() + "'의 결과가 나왔어요! 확인해보세요.";

        for (Long voterId : voterIds) {
            NotificationEvent event = new NotificationEvent(
                    voterId,
                    SYSTEM_USER_ID,
                    NotificationType.BALANCE_RESULT,
                    game.getPostId(),
                    message
            );
            notificationProducer.send(event);
        }
        log.info("[BALANCE-GAME] Sent result notifications to {} voters for postId={}", voterIds.size(), game.getPostId());
    }

    @Override
    @Transactional(readOnly = true)
    public BalanceGameActiveResponse getAllGames(Long userId) {
        List<BalanceGame> games = balanceGameRepository.findRecentGames();
        List<BalanceGameResponse> responses = new ArrayList<>();

        for (BalanceGame game : games) {
            long countA = 0;
            long countB = 0;
            List<Object[]> counts = balanceVoteRepository.countByPostIdGroupByChoice(game.getPostId());
            for (Object[] row : counts) {
                String choice = (String) row[0];
                Long cnt = (Long) row[1];
                if ("A".equals(choice)) countA = cnt;
                else if ("B".equals(choice)) countB = cnt;
            }

            String myChoice = null;
            if (userId != null) {
                myChoice = balanceVoteRepository.findByPostIdAndUserId(game.getPostId(), userId)
                        .map(BalanceVote::getChoice)
                        .orElse(null);
            }

            responses.add(BalanceGameResponse.of(game, countA, countB, myChoice));
        }

        return BalanceGameActiveResponse.of(responses);
    }

    private record ParsedGame(String question, String optionA, String optionB, List<String> playerNames) {}

    private boolean usesOnlyAllowedPlayers(ParsedGame game, Set<String> allowedPlayerNames) {
        if (game.playerNames == null || game.playerNames.isEmpty()) {
            log.warn("[BALANCE-GAME] rejected game with empty player_names. question={}", game.question);
            return false;
        }
        for (String playerName : game.playerNames) {
            if (!allowedPlayerNames.contains(playerName)) {
                log.warn("[BALANCE-GAME] rejected game with unknown player. playerName={}, question={}", playerName, game.question);
                return false;
            }
        }
        return true;
    }

    private List<ParsedGame> parseGamesFromLlm(String raw) {
        if (raw == null || raw.isBlank()) return List.of();
        try {
            String json = raw.strip();
            if (json.startsWith("```")) {
                json = json.replaceAll("```json\\s*", "").replaceAll("```\\s*", "");
            }

            JsonNode arrayNode = objectMapper.readTree(json);
            if (!arrayNode.isArray()) return List.of();

            List<ParsedGame> games = new ArrayList<>();
            for (JsonNode node : arrayNode) {
                String question = node.path("question").asText("");
                String optionA = node.path("option_a").asText("");
                String optionB = node.path("option_b").asText("");
                List<String> playerNames = new ArrayList<>();
                JsonNode playerNamesNode = node.path("player_names");
                if (playerNamesNode.isArray()) {
                    for (JsonNode playerNameNode : playerNamesNode) {
                        String playerName = playerNameNode.asText("");
                        if (!playerName.isBlank()) {
                            playerNames.add(playerName);
                        }
                    }
                }
                if (!question.isBlank() && !optionA.isBlank() && !optionB.isBlank()) {
                    games.add(new ParsedGame(question, optionA, optionB, playerNames));
                }
            }
            return games;
        } catch (Exception e) {
            log.error("[BALANCE-GAME] Failed to parse LLM response. raw={}", raw, e);
            return List.of();
        }
    }
}
