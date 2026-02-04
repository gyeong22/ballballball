package com.mandarin.backend.indoor.dto.request;

import com.mandarin.backend.indoor.dto.common.IndoorLandmarkType;
import jakarta.validation.constraints.Min;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorLandmarksRequest {

    private IndoorLandmarkType type;

    private String q;

    @Builder.Default
    @Min(1)
    private Integer limit = 200;

    @Builder.Default
    @Min(0)
    private Integer offset = 0;
}
