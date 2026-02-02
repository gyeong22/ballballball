package com.mandarin.backend.common.ai.llm.service;

import com.mandarin.backend.common.ai.llm.dto.ChatMessageDto;

import java.util.List;

public interface LlmService {
    String chat(List<ChatMessageDto> messages);
}
