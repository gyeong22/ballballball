package com.mandarin.backend.indoor.dto.response;

import lombok.*;

import java.util.List;

@Getter
@Setter
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class IndoorPoisResponse {

    private Long mapId;

    private List<PoiItem> pois;
}
