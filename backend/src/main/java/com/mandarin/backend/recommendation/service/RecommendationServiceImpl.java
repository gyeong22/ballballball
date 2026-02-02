package com.mandarin.backend.recommendation.service;

import com.mandarin.backend.companion.dto.CompanionViewResponse;
import com.mandarin.backend.companion.repository.CompanionRepository;
import com.mandarin.backend.recommendation.client.MlScoringClient;
import com.mandarin.backend.recommendation.dto.*;
import com.mandarin.backend.recommendation.entity.RecommendationActionLog;
import com.mandarin.backend.recommendation.repository.RecommendImpressionJdbcRepository;
import com.mandarin.backend.recommendation.repository.RecommendationActionLogRepository;
import com.mandarin.backend.recommendation.repository.RecommendationJdbcRepository;
import com.mandarin.backend.recommendation.repository.UserEmbeddingJdbcRepository;
import com.mandarin.backend.recommendation.util.DisplayScoreUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@Slf4j
public class RecommendationServiceImpl implements RecommendationService {

    private final UserEmbeddingJdbcRepository userEmbeddingJdbcRepository;
    private final RecommendationJdbcRepository recommendationJdbcRepository;
    private final MlScoringClient mlScoringClient;
    private final CompanionRepository companionRepository;
    private final RecommendationActionLogRepository recommendationActionLogRepository;
    private final RecommendImpressionJdbcRepository recommendImpressionJdbcRepository;


    public RecommendationServiceImpl(UserEmbeddingJdbcRepository userEmbeddingJdbcRepository,
                                     RecommendationJdbcRepository recommendationJdbcRepository,
                                     MlScoringClient mlScoringClient,
                                     CompanionRepository companionRepository,
                                     RecommendationActionLogRepository recommendationActionLogRepository,
                                     RecommendImpressionJdbcRepository recommendImpressionJdbcRepository) {
        this.userEmbeddingJdbcRepository = userEmbeddingJdbcRepository;
        this.recommendationJdbcRepository = recommendationJdbcRepository;
        this.mlScoringClient = mlScoringClient;
        this.companionRepository = companionRepository;
        this.recommendationActionLogRepository = recommendationActionLogRepository;
        this.recommendImpressionJdbcRepository = recommendImpressionJdbcRepository;
    }

    @Override
    public CompanionRecommendationResponse getRecommendations(CompanionRecommendationRequest req, long userId) {

        UUID sessionId = req.getSessionId();
        UUID requestId = UUID.randomUUID();

        int size = (req.getSize() == null || req.getSize() <= 0) ? 5 : req.getSize();

        // 1. 유저 임베딩 조회
        // UserEmbeddingJdbcRepository의 float[] getEmbedding(userId)
        float[] userVec = userEmbeddingJdbcRepository.getEmbedding(userId);
        if (userVec == null || userVec.length == 0) {
            return CompanionRecommendationResponse.builder()
                    .requestId(requestId)
                    .sessionId(sessionId)
                    .algo("fallback_no_userEmbedding")
                    .companions(List.of())
                    .build();
        }
        // 2. 후보 모임 조회
        // TODO 2-1 태그 필터링(나중에)
        // 2-2 cos 유사도 기준 top 30

        // 특성들 받아오기(top K만)
        List<FeatureRow> rows = recommendationJdbcRepository.findTopKFeatures(userVec, 30, userId);

        log.info("[RECO][CANDIDATES] rows.size={}", rows.size());
        rows.stream().limit(3).forEach(r ->
                log.info("[RECO][ROW] id={} simP={} simC={}",
                        r.getCompanionId(), r.getSimUserMeetingProfile(), r.getSimUserMeetingContent())
        );


        if (rows.isEmpty()) {
            return CompanionRecommendationResponse.builder()
                    .requestId(requestId)
                    .sessionId(sessionId)
                    .algo("cosine_v1")
                    .companions(List.of())
                    .build();
        }

        // 3. LGBM /score 호출
        // 3-3) ScoreItem 구성 (LGBM 입력)
        List<ScoreItem> scoreItems = rows.stream()
                .map(r -> new ScoreItem(
                        r.getCompanionId(),
                        new ScoreFeatures(
                                r.getSimUserMeetingProfile(),
                                r.getSimUserMeetingContent(),
                                r.getMeetingProfileCount(),
                                r.getMeetingAgeHours(),
                                r.getRemainingSlots()
                        )
                ))
                .toList();

        ScoreResponse scoreResponse =
                mlScoringClient.score(new ScoreRequest(requestId, scoreItems));

        // 실패 방지
        if (scoreResponse == null || scoreResponse.getItems() == null || scoreResponse.getItems().isEmpty()) {
            return CompanionRecommendationResponse.builder()
                    .requestId(requestId)
                    .sessionId(sessionId)
                    .algo("score_failed")
                    .companions(List.of())
                    .build();
        }

        Map<Long, Double> scoreMap = scoreResponse.getItems().stream()
                .collect(Collectors.toMap(
                        ScoreResponse.Item::getCompanionId,
                        ScoreResponse.Item::getScore,
                        (a, b) -> Math.max(a, b)
                ));

        List<Long> topIds = scoreItems.stream()
                .map(ScoreItem::getCompanionId)
                .filter(scoreMap::containsKey)
                .sorted((a, b) -> Double.compare(scoreMap.get(b), scoreMap.get(a)))
                .limit(size)
                .toList();

        String algo = scoreResponse.getModelVersion();

        // 추천 확인
        if (topIds.isEmpty()) {
            return CompanionRecommendationResponse.builder()
                    .requestId(requestId)
                    .sessionId(sessionId)
                    .algo(algo)
                    .companions(List.of())
                    .build();
        }

        // 4. score 기준 TopN 선정
        List<CompanionViewResponse> views = companionRepository.findCompanionViewsByIds(topIds, userId);
        List<CompanionRecommendationResponse.RecommendationScoreView> scores = new ArrayList<>();

        if (views == null || views.isEmpty()) {
            return CompanionRecommendationResponse.builder()
                    .requestId(requestId)
                    .sessionId(sessionId)
                    .algo(algo)
                    .companions(List.of())
                    .build();
        }

        Map<Long, CompanionViewResponse> viewMap = views.stream()
                .collect(Collectors.toMap(CompanionViewResponse::getCompanionId, v -> v));

        // 5. return할 TopN의 자세한 정보 조회해서 return
        Map<Long, FeatureRow> rowMap = rows.stream()
                .collect(Collectors.toMap(
                        FeatureRow::getCompanionId,
                        r -> r,
                        (a, b) -> a
                ));
        // 모델 학습을 위한 스냅샷 저장
        try {
            recommendImpressionJdbcRepository.insertBatch(
                    requestId,
                    sessionId,
                    userId,
                    algo,
                    topIds,
                    rowMap,
                    scoreMap
            );
        } catch (Exception e) {
            log.warn("[RECO][IMPRESSION_SAVE_FAILED] requestId={} userId={}", requestId, userId, e);
        }


        List<CompanionViewResponse> ordered = new ArrayList<>();
        for (Long id : topIds) {
            CompanionViewResponse v = viewMap.get(id);
            if (v == null) continue;

            ordered.add(v);

            // 점수 추가
            FeatureRow fr = rowMap.get(id);
            double score = scoreMap.getOrDefault(id, 0.0); // 없으면 0점

            double profilePct = (fr == null) ? 0 : DisplayScoreUtil.toPct(fr.getSimUserMeetingProfile());
            double companionPct = (fr == null) ? 0 : DisplayScoreUtil.toPct(fr.getSimUserMeetingContent());
            double fitPct = DisplayScoreUtil.toPct(score);

            scores.add(CompanionRecommendationResponse.RecommendationScoreView.builder()
                    .companionId(id)
                    .profileMatchPct(profilePct)
                    .companionMatchPct(companionPct)
                    .fitScorePct(fitPct)
                    .build());
        }

        return CompanionRecommendationResponse.builder()
                .requestId(requestId)
                .sessionId(sessionId)
                .algo(algo) // scoreResponse modelVersion
                .companions(ordered)
                .scores(scores)
                .build();

    }

    @Transactional
    @Override
    public RecommendationClickResponse click(RecommendationClickRequest req, Long userId) {

        RecommendationActionLog saved = recommendationActionLogRepository.save(
                RecommendationActionLog.builder()
                        .requestId(req.getRequestId())
                        .sessionId(req.getSessionId())
                        .userId(userId)
                        .companionId(req.getCompanionId())
                        .actionType("CLICK")
                        .build()
        );

        return RecommendationClickResponse.builder()
                .actionId(saved.getActionId())
                .createdAt(saved.getCreatedAt())
                .build();
    }

}
