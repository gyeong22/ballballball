package com.mandarin.backend.recommendation.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Getter;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
public class ScoreResponse {

    private List<Item> items;

    @JsonProperty("model_version")
    private String modelVersion;

    @Getter @Setter
    public static class Item {
        @JsonProperty("companion_id")
        private Long companionId;
        private Double score;
    }
}
