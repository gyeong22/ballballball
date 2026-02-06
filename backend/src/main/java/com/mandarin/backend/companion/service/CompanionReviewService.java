package com.mandarin.backend.companion.service;

import com.mandarin.backend.companion.dto.ReviewCreateRequest;
import com.mandarin.backend.companion.dto.ReviewResponse;

import java.util.List;

public interface CompanionReviewService {

    void createReview(Long companionId, Long reviewerId, ReviewCreateRequest request);

    List<ReviewResponse> getReviewsByCompanion(Long companionId);

    List<ReviewResponse> getReviewsByUser(Long userId);
}
