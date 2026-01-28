package com.mandarin.backend.onboarding.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.onboarding.dto.OnboardingAnswerSubmitRequest;
import com.mandarin.backend.onboarding.dto.OnboardingQuestionResponse;
import com.mandarin.backend.onboarding.dto.OnboardingSubmitResponse;
import com.mandarin.backend.onboarding.service.OnboardingService;
import com.mandarin.backend.security.principal.UserPrincipal;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/onboarding")
public class OnboardingController {
    private final OnboardingService onboardingService;
    public OnboardingController(OnboardingService onboardingService) {
        this.onboardingService = onboardingService;
    }

    @GetMapping("/questions")
    public ApiResponse<List<OnboardingQuestionResponse>> getQuestions() {
        return ApiResponse.success(onboardingService.getQuestions());
    }

    @PostMapping("/submit")
    public ApiResponse<OnboardingSubmitResponse> submitAnswer(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody OnboardingAnswerSubmitRequest req
            ) {
        Long userId = principal.getUserId();
        OnboardingSubmitResponse res = onboardingService.submitAnswer(userId, req);
        return ApiResponse.success(res);
    }

}
