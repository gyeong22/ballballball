package com.mandarin.backend.recommendation.dto;

import lombok.*;

import java.util.UUID;

@Getter
@AllArgsConstructor
@Builder
public class CompanionRecommendationRequest {

    private UUID sessionId;

    private Integer size;

    private String algo;
}
