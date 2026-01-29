package com.mandarin.backend.recommendation.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.mandarin.backend.companion.dto.CompanionViewResponse;
import lombok.*;

import java.util.List;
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

    /**
     * 실제 적용된 추천 모델명
     * 예: "lgbm_v1"
     */
    private String algo;

    private List<CompanionViewResponse> companions;
}