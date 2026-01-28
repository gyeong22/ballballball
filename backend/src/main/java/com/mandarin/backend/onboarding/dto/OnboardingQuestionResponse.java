package com.mandarin.backend.onboarding.dto;

import com.mandarin.backend.onboarding.entity.AnswerType;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
@AllArgsConstructor
public class OnboardingQuestionResponse {
    private Long questionId;
    private String code; // 질문 코드
    private String title; // 질문 제목
    private AnswerType answerType;
    private int maxSelect;

    private List<OptionResponse> options;

    @Getter
    @AllArgsConstructor
    public static class OptionResponse {
        private Long optionId;
        private String label; // 답변 문구
        private String valueCode; // 답변 코드

    }
}
