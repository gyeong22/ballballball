package com.mandarin.backend.onboarding.service;

import com.mandarin.backend.onboarding.dto.OnboardingAnswerSubmitRequest;
import com.mandarin.backend.onboarding.dto.OnboardingQuestionResponse;

import java.util.List;

public interface OnboardingService {
    List<OnboardingQuestionResponse> getQuestions();

    void submitAnswer(Long userId, OnboardingAnswerSubmitRequest req);
}
