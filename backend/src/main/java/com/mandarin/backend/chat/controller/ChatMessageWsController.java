package com.mandarin.backend.chat.controller;

import com.mandarin.backend.chat.dto.ChatMessageBroadcastResponse;
import com.mandarin.backend.chat.dto.ChatSendRequest;
import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.service.ChatMessageService;
import lombok.RequiredArgsConstructor;
import org.springframework.messaging.handler.annotation.DestinationVariable;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Controller;

import java.time.Instant;

@Controller
@RequiredArgsConstructor
public class ChatMessageWsController {

    private final SimpMessagingTemplate messagingTemplate;
    private final ChatMessageService chatMessageService;

    @MessageMapping("/chat/rooms/{roomId}/messages") // => /app/chat/rooms/{roomId}/messages
    public void send(@DestinationVariable Long roomId, ChatSendRequest request) {

        Long senderId = request.getSenderId();
        String content = request.getContent();

        ChatMessage saved = chatMessageService.save(roomId, senderId, content);

        // TODO: 나중에 senderId는 Principal에서 꺼내기
        ChatMessageBroadcastResponse payload = ChatMessageBroadcastResponse.builder()
                .messageId(saved.getId())        // 있으면 넣어주면 좋음
                .roomId(saved.getRoomId())
                .senderId(saved.getUserId())     // 엔티티 필드가 userId니까 이게 맞음
                .content(saved.getContent())
                .createdAt(saved.getCreatedAt())
                .build();

        messagingTemplate.convertAndSend("/topic/chat/rooms/" + roomId, payload);
    }
}
