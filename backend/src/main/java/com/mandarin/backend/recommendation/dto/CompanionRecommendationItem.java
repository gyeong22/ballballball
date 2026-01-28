package com.mandarin.backend.recommendation.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.*;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CompanionRecommendationItem {

    @JsonProperty("companion_id")
    private Long companionId;

    private String title;

    @JsonProperty("content_preview")
    private String contentPreview;

    @JsonProperty("max_participants")
    private Integer maxParticipants;

    @JsonProperty("current_participants")
    private Integer currentParticipants;

    private String status;

    private Integer position;
}
