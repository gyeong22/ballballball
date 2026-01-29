package com.mandarin.backend.recommendation.dto;

import lombok.*;

@Builder
@Getter
@Setter
@AllArgsConstructor(access = AccessLevel.PUBLIC)
public class FeatureRow {
    private Long companionId;
    private Double simUserMeetingProfile;
    private Double simUserMeetingContent;
    private Integer meetingProfileCount;
    private Double meetingAgeHours;
    private Integer remainingSlots;
}
