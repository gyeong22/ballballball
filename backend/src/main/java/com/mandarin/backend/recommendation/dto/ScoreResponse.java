package com.mandarin.backend.recommendation.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.*;

import java.util.List;

@Getter
@Setter
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class ScoreResponse {

    private List<Item> items;

    @JsonProperty("model_version")
    private String modelVersion;

    @Getter
    @Setter
    @Builder
    @AllArgsConstructor
    @NoArgsConstructor
    public static class Item {
        @JsonProperty("companion_id")
        private Long companionId;
        private Double score;
    }
}
