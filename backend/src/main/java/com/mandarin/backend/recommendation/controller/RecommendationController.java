package com.mandarin.backend.recommendation.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.recommendation.dto.CompanionRecommendationRequest;
import com.mandarin.backend.recommendation.dto.CompanionRecommendationResponse;
import com.mandarin.backend.recommendation.dto.RecommendationClickRequest;
import com.mandarin.backend.recommendation.dto.RecommendationClickResponse;
import com.mandarin.backend.recommendation.service.RecommendationService;
import com.mandarin.backend.recommendation.service.RecommendationServiceImpl;
import com.mandarin.backend.security.principal.UserPrincipal;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@Slf4j
@RequestMapping("/api/v1/companions/recommendations")
public class RecommendationController {

    private final RecommendationService recommendationService;

    public RecommendationController (RecommendationService recommendationService) {
        this.recommendationService = recommendationService;
    }

    @GetMapping
    public ResponseEntity<ApiResponse<CompanionRecommendationResponse>> getRecommendations(
            @RequestHeader("X-Session-Id")UUID sessionId,
            @RequestParam(defaultValue = "5")Integer size, // size: 5
            @RequestParam(defaultValue = "lgbm")String algo, // 기본 모델: lgbm 고정
            @AuthenticationPrincipal UserPrincipal userPrincipal
            ) {

        long userId = userPrincipal.getUserId();

        // UUID가 헤더에 있기 때문에 ModelAttribute로 받을 수 없음
        CompanionRecommendationRequest req = CompanionRecommendationRequest.builder()
                .sessionId(sessionId)
                .size(size)
                .algo(algo)
                .build();

        CompanionRecommendationResponse res = recommendationService.getRecommendations(req, userId);




        return ResponseEntity.ok(ApiResponse.success(res));
    }

    @PostMapping("/click")
    public ResponseEntity<ApiResponse<RecommendationClickResponse>> click(
            @AuthenticationPrincipal UserPrincipal userPrincipal,
            @RequestBody RecommendationClickRequest req) {

        Long userId = userPrincipal.getUserId();
        RecommendationClickResponse res = recommendationService.click(req, userId);

        return ResponseEntity.ok(ApiResponse.success(res));
    }
}
