package com.mandarin.backend.indoor.dto.response;


import lombok.*;

@AllArgsConstructor
@Builder
@Data
public class PoiItem {
    private Long poiId;

    private String name;

    private String category;

    private double x;

    private double y;
}
