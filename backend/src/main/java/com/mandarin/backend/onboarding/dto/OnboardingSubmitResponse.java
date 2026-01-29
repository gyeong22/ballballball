package com.mandarin.backend.onboarding.dto;

import com.mandarin.backend.auth.dto.TokenResponse;
import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class OnboardingSubmitResponse {
    private boolean companionSurveyCompleted;
    private TokenResponse token;
}
