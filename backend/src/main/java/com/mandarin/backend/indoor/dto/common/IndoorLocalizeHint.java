package com.mandarin.backend.indoor.dto.common;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorLocalizeHint {

    @NotNull
    private Double x;

    @NotNull
    private Double y;

    @Builder.Default
    @Positive
    private Double radiusMeters = 25.0;
}
