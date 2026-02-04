package com.mandarin.backend.indoor.dto.common;

import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorRouteOptions {

    @Builder.Default
    @Positive
    private Double waypointSpacingMeters = 1.5;

    @Builder.Default
    @Positive
    private Double turnAngleThresholdDeg = 35.0;
}
