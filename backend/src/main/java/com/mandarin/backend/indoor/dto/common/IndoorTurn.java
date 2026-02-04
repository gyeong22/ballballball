package com.mandarin.backend.indoor.dto.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorTurn {
    private Integer waypointIdx;
    private IndoorTurnType type;
    private Double angleDeg;
}
