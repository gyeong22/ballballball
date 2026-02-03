package com.mandarin.backend.indoor.dto.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorLocalizeCandidate {
    private Long landmarkId;
    private String imageKey;
    private String canonicalText;
    private Double x;
    private Double y;
    private Double yawDeg;
    private Double score;
}
