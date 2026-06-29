package com.mandarin.backend.balance.rag;

import com.mandarin.backend.balance.entity.BalanceGame;
import com.mandarin.backend.balance.rag.repository.BalanceGameEmbeddingJdbcRepository;
import com.mandarin.backend.balance.rag.repository.KboPlayerEmbeddingJdbcRepository;
import com.mandarin.backend.common.ai.embedding.dto.EmbeddingResult;
import com.mandarin.backend.common.ai.embedding.service.EmbeddingService;
import com.mandarin.backend.common.util.ContentHashUtil;
import com.mandarin.backend.kbo.entity.KboPlayer;
import com.mandarin.backend.kbo.service.KboPlayerService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.security.NoSuchAlgorithmException;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class BalanceGameRagServiceImpl implements BalanceGameRagService {

    private final KboPlayerService kboPlayerService;
    private final EmbeddingService embeddingService;
    private final ContentHashUtil contentHashUtil;
    private final KboPlayerEmbeddingJdbcRepository kboPlayerEmbeddingJdbcRepository;
    private final BalanceGameEmbeddingJdbcRepository balanceGameEmbeddingJdbcRepository;

    @Override
    @Transactional
    public List<KboPlayer> retrievePlayers(String team, String topic, int topK) {
        List<KboPlayer> activePlayers = kboPlayerService.getActivePlayersByTeam(team);
        for (KboPlayer player : activePlayers) {
            String text = playerEmbeddingText(player);
            String contentHash = contentHashUtil.hash(text);
            if (kboPlayerEmbeddingJdbcRepository.existsCurrentEmbedding(player.getPlayerId(), contentHash)) {
                continue;
            }

            EmbeddingResult result = embed(text);
            kboPlayerEmbeddingJdbcRepository.upsert(
                    player.getPlayerId(),
                    result.embedding(),
                    result.embeddingModel(),
                    result.contentHash()
            );
        }

        EmbeddingResult queryEmbedding = embed(topic);
        List<KboPlayer> retrieved = kboPlayerEmbeddingJdbcRepository.findTopKActivePlayersBySimilarity(
                team,
                queryEmbedding.embedding(),
                topK
        );
        if (retrieved.isEmpty()) {
            log.warn("[BALANCE-RAG] no retrieved players. team={}, fallback active players", team);
            return activePlayers.stream().limit(topK).toList();
        }
        return retrieved;
    }

    @Override
    @Transactional(readOnly = true)
    public List<String> findSimilarQuestions(String topic, int topK) {
        EmbeddingResult queryEmbedding = embed(topic);
        return balanceGameEmbeddingJdbcRepository.findSimilarQuestions(queryEmbedding.embedding(), topK);
    }

    @Override
    @Transactional
    public void saveGameEmbedding(BalanceGame game) {
        String text = gameEmbeddingText(game);
        EmbeddingResult result = embed(text);
        balanceGameEmbeddingJdbcRepository.upsert(
                game.getPostId(),
                result.embedding(),
                result.embeddingModel(),
                result.contentHash()
        );
    }

    private String playerEmbeddingText(KboPlayer player) {
        return """
                선수명: %s
                팀: %s
                등번호: %s
                포지션: %s
                리그: KBO
                상태: %s
                """.formatted(
                player.getName(),
                player.getTeam(),
                player.getBackNumber(),
                player.getPosition(),
                player.getStatus()
        ).strip();
    }

    private EmbeddingResult embed(String text) {
        try {
            return embeddingService.embed(text);
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("Embedding hash algorithm is unavailable", e);
        }
    }

    private String gameEmbeddingText(BalanceGame game) {
        return """
                질문: %s
                선택지 A: %s
                선택지 B: %s
                """.formatted(game.getQuestion(), game.getOptionA(), game.getOptionB()).strip();
    }
}
