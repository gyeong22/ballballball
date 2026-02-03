package com.mandarin.backend.indoor.dto.response;

import com.mandarin.backend.indoor.dto.common.IndoorLandmarkItem;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.util.List;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorLandmarksResponse {

    private Long mapId;

    @Builder.Default
    private List<IndoorLandmarkItem> landmarks = List.of();
}
