package com.mandarin.backend.onboarding.service;

import com.mandarin.backend.onboarding.dto.OnboardingAnswerSubmitRequest;
import com.mandarin.backend.onboarding.dto.OnboardingQuestionResponse;
import com.mandarin.backend.onboarding.dto.OnboardingSubmitResponse;

import java.util.List;

public interface OnboardingService {
    List<OnboardingQuestionResponse> getQuestions();

    OnboardingSubmitResponse submitAnswer(Long userId, OnboardingAnswerSubmitRequest req);
}
