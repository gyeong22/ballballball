package com.mandarin.backend.onboarding.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class AnswerRow {

    private String code; // 질문 코드 (VIEW_STYLE)
    private String valueCode; // 옵션 코드 (CHEER)
    private String label; // 옵션 라벨
    private int questionOrder; // 질문 displayOrder
    private int optionOrder; // 답변 displayOrder
}

