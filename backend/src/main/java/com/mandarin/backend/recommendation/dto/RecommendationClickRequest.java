package com.mandarin.backend.recommendation.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotNull;
import lombok.*;

import java.util.UUID;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class RecommendationClickRequest {

    @NotNull
    @JsonProperty("request_id")
    private UUID requestId;

    @NotNull
    @JsonProperty("session_id")
    private UUID sessionId;

    @NotNull
    @JsonProperty("companion_id")
    private Long companionId;
}
