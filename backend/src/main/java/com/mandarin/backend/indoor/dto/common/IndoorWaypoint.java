package com.mandarin.backend.indoor.dto.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorWaypoint {
    private Integer idx;
    private Double x;
    private Double y;
    private IndoorWaypointKind kind;
}
