package com.mandarin.backend.user.embedding.service;

import com.mandarin.backend.common.ai.embedding.dto.EmbeddingResult;
import com.mandarin.backend.common.ai.embedding.service.EmbeddingService;
import com.mandarin.backend.onboarding.dto.AnswerRow;
import com.mandarin.backend.onboarding.repository.UserOnboardingAnswerRepository;
import com.mandarin.backend.recommendation.entity.UserEmbedding;
import com.mandarin.backend.recommendation.repository.UserEmbeddingJdbcRepository;
import com.mandarin.backend.user.embedding.repository.UserEmbRepository;
import com.mandarin.backend.user.entity.Team;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.TeamRepository;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.nio.charset.StandardCharsets;
import java.security.NoSuchAlgorithmException;
import java.time.OffsetDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
@Slf4j
public class UserEmbServiceImpl implements UserEmbService {
    private final UserEmbRepository userEmbRepository;
    private final EmbeddingService embeddingService;

    private final UserRepository userRepository;
    private final TeamRepository teamRepository;
    private final UserOnboardingAnswerRepository userOnboardingAnswerRepository;
    private final UserEmbeddingJdbcRepository jdbcRepository;
    public UserEmbServiceImpl(UserEmbRepository userEmbRepository,
                              EmbeddingService embeddingService,
                              UserRepository userRepository,
                              TeamRepository teamRepository,
                              UserOnboardingAnswerRepository userOnboardingAnswerRepository,
                              UserEmbeddingJdbcRepository jdbcRepository) {
        this.userEmbRepository = userEmbRepository;
        this.embeddingService = embeddingService;
        this.userRepository = userRepository;
        this.teamRepository = teamRepository;
        this.userOnboardingAnswerRepository = userOnboardingAnswerRepository;
        this.jdbcRepository = jdbcRepository;
    }

    @Override
    public void createUserEmb(Long userId, String text) {

        try{
            EmbeddingResult result = embeddingService.embed(text);

            // 임베딩 값 따로 저장
            jdbcRepository.upsertEmbedding(userId, result.embedding());

        }catch (NoSuchAlgorithmException e){
            log.error("create user embedding error: {}", e.getMessage());
        }
    }

    @Override
    @Transactional
    public void createUserEmbeddingFromOnboarding(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new IllegalArgumentException("user not found: " + userId));

        String teamName = "";
        Long teamId = user.getFavoriteTeam();
        if (teamId != null) {
            teamName = teamRepository.findById(teamId)
                    .map(Team::getName)
                    .orElse("");
        }

        String baseballLevel = user.getBaseballLevel() != null ? user.getBaseballLevel().name() : "";

        List<AnswerRow> rows = userOnboardingAnswerRepository.findAnswerRowsByUserId(userId);

        String text = buildEmbeddingText(teamName, baseballLevel, rows);

        createUserEmb(userId, text);
        log.debug("임베딩 값 저장 완료");
    }

    public String buildEmbeddingText(String teamName, String baseballLevel, List<AnswerRow> rows) {
        // MBTI 합치기
        Map<String, String> mbti = new HashMap<>();
        for (AnswerRow r : rows) {
            if (r.getCode().startsWith("MBTI_")) {
                mbti.put(r.getCode(), r.getValueCode()); // E/I, N/S, F/T, J/P
            }
        }
        String mbtiText = (mbti.getOrDefault("MBTI_EI", "")
                + mbti.getOrDefault("MBTI_NS", "")
                + mbti.getOrDefault("MBTI_FT", "")
                + mbti.getOrDefault("MBTI_JP", "")).trim();

        StringBuilder sb = new StringBuilder();
        sb.append("응원팀: ").append(ns(teamName)).append("\n");
        sb.append("덕력레벨: ").append(ns(baseballLevel)).append("\n");

        if (!mbtiText.isBlank()) {
            sb.append("MBTI: ").append(mbtiText).append("\n");
        }

        for (AnswerRow r : rows) {
            if (r.getCode().startsWith("MBTI_")) continue;
            sb.append(r.getCode())
                    .append(": ")
                    .append(ns(r.getValueCode()))
                    .append(" (")
                    .append(ns(r.getLabel()))
                    .append(")\n");
        }
        return sb.toString().trim();
    }

    private String ns(String v) {
        return v == null ? "" : v.trim();
    }



}
