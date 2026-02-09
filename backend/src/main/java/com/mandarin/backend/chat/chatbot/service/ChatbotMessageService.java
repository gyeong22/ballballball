package com.mandarin.backend.chat.chatbot.service;

import com.mandarin.backend.chat.dto.ChatMessageBroadcastResponse;

public interface ChatbotMessageService {

    /**
     * 유저 질문에 대한 챗봇 응답 생성 + 저장 + 브로드캐스트 DTO 반환
     */
    ChatMessageBroadcastResponse reply(Long roomId, String userQuestion);
}
