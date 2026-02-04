package com.mandarin.backend.indoor.dto.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorDestination {
    private Long poiId;
    private String name;
    private Double x;
    private Double y;
}
