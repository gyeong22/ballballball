package com.mandarin.backend.recommendation.service;

import com.mandarin.backend.recommendation.dto.*;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Service
@Slf4j
public class RecommendationServiceImpl implements RecommendationService {
    @Override
    public CompanionRecommendationResponse getRecommendations(CompanionRecommendationRequest req, long userId) {

        UUID sessionId = req.getSessionId();
        int size = req.getSize();


        return null;

        /*

        // 1. 유저 임베딩 조회
        UserEmbedding userEmb = userEmbeddingRepository.findById(userId)
                .orElseThrow(() -> new IllegalStateException("UserEmbedding not found: " + userId));
        float[] userVec = userEmb.toFloatArray(); // TODO: vector -> float[] 변환 메서드

        // 2. 후보 모임 조회(OPEN)
        List<Long> candidateIds = companionRepository.findOpenCandidateIdsByTags(req.getTagNames(), 200);

        if (candidateIds.isEmpty()) {
            return CompanionRecommendationResponse.builder()
                    .requestId(requestId)
                    .companions(List.of())
                    .build();
        }

        // 3. feature 계산
        Instant now = Instant.now();
        List<ScoreItem> scoreItems = new ArrayList<>();

        for (Long companionId : candidateIds) {

            // 3-1) 메타 조회
            Companion companion = companionRepository.findById(companionId).orElse(null);
            if (companion == null) continue;

            int remainingSlots = companionRepository.getRemainingSlots(companionId); // max - accepted
            if (remainingSlots <= 0) continue;

            int meetingProfileCount = companionProfileEmbeddingRepository.getProfileCount(companionId);

            // created_at → meeting_age_hours
            Instant createdAt = companion.getCreatedAt();   // 엔티티가 Instant면 그대로, 아니면 변환 필요
            double meetingAgeHours = Duration.between(createdAt, now).toMinutes() / 60.0;

            // 3-2) 벡터 조회
            float[] profileVec = companionProfileEmbeddingRepository.findAvgEmbedding(companionId);
            float[] contentVec = companionContentEmbeddingRepository.findEmbedding(companionId);

            // 3-3) 유사도 계산
            double simProfile = SimilarityUtil.cosine01(userVec, profileVec);
            double simContent = SimilarityUtil.cosine01(userVec, contentVec);

            ScoreFeatures features = ScoreFeatures.builder()
                    .simUserMeetingProfile(simProfile)
                    .simUserMeetingContent(simContent)
                    .meetingProfileCount(meetingProfileCount)
                    .meetingAgeHours(meetingAgeHours)
                    .remainingSlots(remainingSlots)
                    .build();

            scoreItems.add(ScoreItem.builder()
                    .companionId(companionId)
                    .features(features)
                    .build());
        }

        if (scoreItems.isEmpty()) {
            return CompanionRecommendationResponse.builder()
                    .requestId(requestId)
                    .companions(List.of())
                    .build();
        }



        // 4. LGBM /score 호출
        ScoreRequest scoreRequest = ScoreRequest.builder()
                .items(scoreItems)
                .build();

        ScoreResponse scoreResponse = mlScoringClient.score(scoreRequest);

        // companionId -> score
        Map<Long, Double> scoreMap = scoreResponse.getItems().stream()
                .collect(Collectors.toMap(ScoreResponse.Item::getCompanionId, ScoreResponse.Item::getScore));

        // 5. score 기준 TopN 선정

        List<Long> topIds = scoreItems.stream()
                .map(ScoreItem::getCompanionId)
                .filter(scoreMap::containsKey)
                .sorted((a, b) -> Double.compare(scoreMap.get(b), scoreMap.get(a)))
                .limit(size)
                .toList();

        if (topIds.isEmpty()) {
            return CompanionRecommendationResponse.builder()
                    .requestId(requestId)
                    .companions(List.of())
                    .build();
        }

        // 5-1) return용 자세한 정보 조회
        List<CompanionViewResponse> views = companionRepository.findCompanionViewsByIds(topIds);

        // 추천 순서 유지
        Map<Long, CompanionViewResponse> viewMap = views.stream()
                .collect(Collectors.toMap(CompanionViewResponse::getCompanionId, v -> v));

        List<CompanionViewResponse> ordered = new ArrayList<>();
        for (Long id : topIds) {
            CompanionViewResponse v = viewMap.get(id);
            if (v != null) ordered.add(v);
        }

        // 5-1. return용 자세한 정보 조회

        // 5-2. finalPosition 부여(1..N)   // 결과용
        // 6. 저장 저장 (finalPosition 저장) Impression에
        List<RecommendationImpression> impressions = new ArrayList<>();
        Instant savedAt = Instant.now();

        for (Long id : topIds) {
            Double s = scoreMap.get(id);
            if (s == null) continue;

            impressions.add(RecommendationImpression.builder()
                    .requestId(requestId)
                    .sessionId(sessionId)
                    .userId(userId)
                    .companionId(id)
                    .algoVersion("lgbm_v1")
                    .scoreLgbm(s.floatValue())
                    .createdAt(savedAt)
                    .build());
        }
        recommendationImpressionRepository.saveAll(impressions);

        // 8) ResponseDTO 생성
        return CompanionRecommendationResponse.builder()
                .requestId(requestId)
                .companions(ordered)
                .build();

        // 7. ResponseDTO 생성 (finalPosition 내려줌)


         */
    }

    @Override
    public RecommendationClickResponse click(RecommendationClickRequest req) {
        // 1. validation
        // 2. recommendationLog 저장

        return null;
    }
}
