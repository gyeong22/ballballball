package com.mandarin.backend.recommendation.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import lombok.*;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Setter
public class ScoreItem {

    @NotNull
    @JsonProperty("companion_id")
    private Long companionId;

    @NotNull
    @Valid
    private ScoreFeatures features;
}
