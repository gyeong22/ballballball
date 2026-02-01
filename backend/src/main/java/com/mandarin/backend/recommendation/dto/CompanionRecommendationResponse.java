package com.mandarin.backend.recommendation.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.mandarin.backend.companion.dto.CompanionViewResponse;
import lombok.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CompanionRecommendationResponse {
    // 요청 id
    @JsonProperty("request_id")
    private UUID requestId;


    // 사용자의 접속 세션 id
    @JsonProperty("session_id")
    private UUID sessionId;

    private String algo;

    private List<CompanionViewResponse> companions;

    private List<RecommendationScoreView> scores;

    @Getter
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class RecommendationScoreView {

        @JsonProperty("companion_id")
        private Long companionId;

        @JsonProperty("profile_match_pct")
        private Double profileMatchPct;

        @JsonProperty("companion_match_pct")
        private Double companionMatchPct;

        @JsonProperty("fit_score_pct")
        private Double fitScorePct;
    }
}