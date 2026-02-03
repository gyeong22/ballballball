package com.mandarin.backend.indoor.dto.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.util.List;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorLandmarkItem {
    private Long landmarkId;
    private String canonicalText;
    private List<String> aliases;
    private IndoorLandmarkType type;
    private String imageKey;
    private Double x;
    private Double y;
    private Double yawDeg;
    private Integer priority;
}
