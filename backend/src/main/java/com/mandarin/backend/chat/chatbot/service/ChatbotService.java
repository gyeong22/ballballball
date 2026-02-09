package com.mandarin.backend.chat.chatbot.service;

public interface ChatbotService {
    Long getOrCreateRoomId(Long userId);

    Long getOrCreateRoomId(Long userId, String botNickname);
}
