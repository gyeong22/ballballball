package com.mandarin.backend.recommendation.event;

import lombok.Getter;
import lombok.RequiredArgsConstructor;

@Getter
@RequiredArgsConstructor
public class CompanionReviewEvent {
    private final Long userId;
    private final Long companionId;
    private final int rating; // 1~5
}
