package com.mandarin.backend.common.ai.llm.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

import java.util.List;

@Getter
@AllArgsConstructor
public class ChatCompletionRequest {
    private String model;
    private List<ChatMessageDto> messages;
}
