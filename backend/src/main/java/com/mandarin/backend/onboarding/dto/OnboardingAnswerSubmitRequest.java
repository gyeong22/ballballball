package com.mandarin.backend.onboarding.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
@AllArgsConstructor
public class OnboardingAnswerSubmitRequest {
    private Long questionId;
    private List<Long> optionIds;

}
