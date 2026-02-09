package com.mandarin.backend.companion.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.companion.dto.ReviewCreateRequest;
import com.mandarin.backend.companion.service.CompanionReviewService;
import com.mandarin.backend.security.principal.UserPrincipal;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1")
public class CompanionReviewController {

    private final CompanionReviewService companionReviewService;

    @PostMapping("/companions/{companionId}/reviews")
    public ResponseEntity<?> createReview(
            @PathVariable Long companionId,
            @AuthenticationPrincipal UserPrincipal principal,
            @Valid @RequestBody ReviewCreateRequest request
    ) {
        Long reviewerId = principal.getUserId();
        companionReviewService.createReview(companionId, reviewerId, request);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.success(null));
    }

    @GetMapping("/companions/{companionId}/reviews")
    public ResponseEntity<?> getReviewsByCompanion(@PathVariable Long companionId) {
        return ResponseEntity.ok(ApiResponse.success(
                Map.of("reviews", companionReviewService.getReviewsByCompanion(companionId))
        ));
    }

    @GetMapping("/users/{userId}/reviews")
    public ResponseEntity<?> getReviewsByUser(@PathVariable Long userId) {
        return ResponseEntity.ok(ApiResponse.success(
                Map.of("reviews", companionReviewService.getReviewsByUser(userId))
        ));
    }
}
