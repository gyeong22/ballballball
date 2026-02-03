package com.mandarin.backend.indoor.dto.request;

import com.mandarin.backend.indoor.dto.common.IndoorLocalizeHint;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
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
public class IndoorLocalizeRequest {

    @NotNull
    private Long mapId;

    @NotBlank
    private String imageKey;

    @Valid
    private IndoorLocalizeHint hint;

    @Builder.Default
    @Positive
    private Integer maxCandidates = 3;
}
