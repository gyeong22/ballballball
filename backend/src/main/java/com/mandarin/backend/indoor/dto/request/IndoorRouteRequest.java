package com.mandarin.backend.indoor.dto.request;

import com.mandarin.backend.indoor.dto.common.IndoorRouteOptions;
import com.mandarin.backend.indoor.dto.common.IndoorRouteStart;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorRouteRequest {

    @NotNull
    private Long mapId;

    @NotNull
    @Valid
    private IndoorRouteStart start;

    @NotNull
    private Long destinationPoiId;

    @Valid
    private IndoorRouteOptions options;
}
