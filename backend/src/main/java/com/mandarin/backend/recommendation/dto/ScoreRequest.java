package com.mandarin.backend.recommendation.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.*;

import java.util.List;
import java.util.UUID;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ScoreRequest {

    @NotBlank
    private String algo; // 모델명 (예: lgbm_v1)

    @NotNull
    @JsonProperty("request_id")
    private UUID requestId;

    @NotEmpty
    @Valid
    private List<ScoreItem> items;

    @Getter
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class ScoreItem {

        @NotNull
        @JsonProperty("companion_id")
        private Long companionId;

        @NotNull
        @Valid
        private ScoreFeatures features; // ML 점수 계산에 필요한 feature들
    }
}
