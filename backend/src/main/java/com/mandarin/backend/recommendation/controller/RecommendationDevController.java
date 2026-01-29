package com.mandarin.backend.recommendation.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.recommendation.dto.CompanionRecommendationRequest;
import com.mandarin.backend.recommendation.dto.CompanionRecommendationResponse;
import com.mandarin.backend.recommendation.service.RecommendationService;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Profile;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@Profile("dev")
@RestController
@RequestMapping("/api/v1/dev/recommendations")
@RequiredArgsConstructor
public class RecommendationDevController {

    private final RecommendationService recommendationService;

    @GetMapping
    public ApiResponse<CompanionRecommendationResponse> get(
            @RequestParam Long userId,
            @RequestHeader("X-Session-Id") UUID sessionId,
            @RequestParam(defaultValue = "5") Integer size,
            @RequestParam(defaultValue = "v1") String algo
    ) {
        CompanionRecommendationRequest req = CompanionRecommendationRequest.builder()
                .sessionId(sessionId)
                .size(size)
                .algo(algo)
                .build();

        return ApiResponse.success(recommendationService.getRecommendations(req, userId));
    }
}
