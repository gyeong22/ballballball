package com.mandarin.backend.indoor.dto.common;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorRouteStart {

    @NotNull
    private Double x;

    @NotNull
    private Double y;
}
