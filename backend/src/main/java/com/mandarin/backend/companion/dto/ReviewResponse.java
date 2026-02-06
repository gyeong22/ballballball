package com.mandarin.backend.companion.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

import java.time.OffsetDateTime;

@Getter
@AllArgsConstructor
public class ReviewResponse {

    private Long companionReviewId;
    private Long companionId;
    private Long reviewerId;
    private String reviewerNickname;
    private Long revieweeId;
    private int rating;
    private OffsetDateTime createdAt;
}
