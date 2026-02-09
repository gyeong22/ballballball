package com.mandarin.backend.chat.chatbot.service;

public interface BaseballAiService {

    /**
     * 야구 질문에 대한 챗봇 답변 생성
     */
    String answer(String question);

    String answer(String question, String botNickname);

    String answerWithHistory(java.util.List<com.mandarin.backend.common.ai.llm.dto.ChatMessageDto> history,
                             String botNickname);
}
