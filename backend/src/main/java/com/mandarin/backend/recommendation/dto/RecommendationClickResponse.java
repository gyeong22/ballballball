package com.mandarin.backend.recommendation.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.*;

import java.time.OffsetDateTime;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class RecommendationClickResponse {

    @JsonProperty("action_id")
    private Long actionId;

    @JsonProperty("created_at")
    private OffsetDateTime createdAt;
}
