package com.mandarin.backend.recommendation.dto;

import lombok.Builder;
import lombok.Getter;
import lombok.Setter;

@Builder
@Getter
@Setter
public class FeatureRow {
    private Long companionId;
    private Double simUserMeetingProfile;
    private Double simUserMeetingContent;
    private Integer meetingProfileCount;
    private Double meetingAgeHours;
    private Integer remainingSlots;
}
