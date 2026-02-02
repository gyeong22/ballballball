package com.mandarin.backend.common.ai.llm.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class ChatMessageDto {
    private String role;    // "developer" | "user" | "assistant"
    private String content; // message text
}
