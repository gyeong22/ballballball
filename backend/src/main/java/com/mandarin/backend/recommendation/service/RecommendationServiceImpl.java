package com.mandarin.backend.recommendation.service;

import com.mandarin.backend.recommendation.dto.CompanionRecommendationRequest;
import com.mandarin.backend.recommendation.dto.CompanionRecommendationResponse;
import com.mandarin.backend.recommendation.dto.RecommendationClickRequest;
import com.mandarin.backend.recommendation.dto.RecommendationClickResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.UUID;

@Service
@Slf4j
public class RecommendationServiceImpl implements RecommendationService {
    @Override
    public CompanionRecommendationResponse getRecommendations(CompanionRecommendationRequest req, long userId) {
        return null;

        /*
        UUID sessionId = req.getSessionId();
        int size = req.getSize();

        // 1. 유저 임베딩 조회
        float[] userVec = new float[] {};

        // 2. 후보 모임 조회(OPEN)
        List<Long> candidateIds = candidatePort.findOpenCandidateIdsByTags(
                req.getTagNames() == null ? List.of() : req.getTagNames(),
                200
        );

        // 3. request_id 생성
        UUID requestId = UUID.randomUUID();

        if (candidateIds.isEmpty()) {
            return CompanionRecommendationResponse.builder()
                    .requestId(requestId)
                    .companions(List.of())
                    .build();
        }

        // 3. feature 계산
        //    - sim_user_meeting_profile
        //    - sim_user_meeting_content
        //    - meeting_profile_count
        //    - meeting_age_hours
        //    - remaining_slots
        Instant now = Instant.now();
        List<MlScoreRequest.Item> mlItems = new ArrayList<>(candidateIds.size());

        for (Long companionId : candidateIds) {
            int remainingSlots = companionEmbeddingPort.getRemainingSlots(companionId);
            if (remainingSlots <= 0) continue; // 만석 제외

            float[] profileVec = companionEmbeddingPort.getCompanionProfileVecOrThrow(companionId);
            float[] contentVec = companionEmbeddingPort.getCompanionContentVecOrThrow(companionId);

            double simProfile = SimilarityUtil.cosine01(userVec, profileVec);
            double simContent = SimilarityUtil.cosine01(userVec, contentVec);

            int meetingProfileCount = companionEmbeddingPort.getMeetingProfileCount(companionId);

            Instant createdAt = companionEmbeddingPort.getCompanionCreatedAt(companionId);
            double meetingAgeHours = Duration.between(createdAt, now).toMinutes() / 60.0;

            MlScoreRequest.Features feats = MlScoreRequest.Features.builder()
                    .simUserMeetingProfile(simProfile)
                    .simUserMeetingContent(simContent)
                    .meetingProfileCount(meetingProfileCount)
                    .meetingAgeHours(meetingAgeHours)
                    .remainingSlots(remainingSlots)
                    .build();

            mlItems.add(MlScoreRequest.Item.builder()
                    .companionId(companionId)
                    .features(feats)
                    .build());
        }

        if (mlItems.isEmpty()) {
            return CompanionRecommendationResponse.builder()
                    .requestId(requestId)
                    .companions(List.of())
                    .build();
        }
        // 4. LGBM /score 호출
        MlScoreResponse mlRes = mlScoringClient.score(MlScoreRequest.builder().items(mlItems).build());

        Map<Long, Double> scoreMap = mlRes.getItems().stream()
                .collect(Collectors.toMap(
                        MlScoreResponse.Item::getCompanionId,
                        MlScoreResponse.Item::getScore
                ));
        // 5. score 기준 TopN 선정
        List<Long> topIds = mlItems.stream()
                .map(MlScoreRequest.Item::getCompanionId)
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
        // 5-1. return용 자세한 정보 조회
        List<CompanionViewResponse> details = companionViewPort.findViewsByIds(topIds);
        Map<Long, CompanionViewResponse> detailMap = details.stream()
                .collect(Collectors.toMap(CompanionViewResponse::getCompanionId, d -> d));

        List<CompanionViewResponse> ordered = new ArrayList<>(topIds.size());
        for (Long id : topIds) {
            CompanionViewResponse v = detailMap.get(id);
            if (v != null) ordered.add(v);
        }
        // 5-2. finalPosition 부여(1..N)   // 결과용
        // 6. 저장 저장 (finalPosition 저장) Impression에
        impressionPort.saveImpressionsNoPosition(requestId, sessionId, userId, topIds, scoreMap, "lgbm_v1");

        // 7. ResponseDTO 생성 (finalPosition 내려줌)
        return CompanionRecommendationResponse.builder()
                .requestId(requestId)
                .companions(ordered)
                .build();

         */
    }

    @Override
    public RecommendationClickResponse click(RecommendationClickRequest req) {
        // 1. validation
        // 2. recommendationLog 저장

        return null;
    }
}
