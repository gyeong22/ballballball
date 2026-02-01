package com.mandarin.backend.recommendation.service;

import com.mandarin.backend.recommendation.dto.CompanionRecommendationRequest;
import com.mandarin.backend.recommendation.dto.CompanionRecommendationResponse;
import com.mandarin.backend.recommendation.dto.RecommendationClickRequest;
import com.mandarin.backend.recommendation.dto.RecommendationClickResponse;

public interface RecommendationService {
    CompanionRecommendationResponse getRecommendations(CompanionRecommendationRequest req, long userId);

    RecommendationClickResponse click(RecommendationClickRequest req, Long userId);
}
