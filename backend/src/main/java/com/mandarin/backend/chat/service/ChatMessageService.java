package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.entity.ChatMessageType;
import com.mandarin.backend.chat.repository.ChatMessageRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ChatMessageService {

    private final ChatMessageRepository chatMessageRepository;

    @Transactional
    public ChatMessage save(Long roomId, Long senderId, String content) {
        ChatMessage message = ChatMessage.of(roomId, senderId, ChatMessageType.TEXT, content);
        return chatMessageRepository.save(message);
    }
}
