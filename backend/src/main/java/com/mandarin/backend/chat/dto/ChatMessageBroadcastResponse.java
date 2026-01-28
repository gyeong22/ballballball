package com.mandarin.backend.chat.dto;

import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.entity.ChatMessageType;
import lombok.Builder;
import lombok.Getter;

import java.time.Instant;
import java.time.OffsetDateTime;

@Getter
@Builder
public class ChatMessageBroadcastResponse {
    private Long messageId;
    private Long roomId;
    private Long userId;
    private ChatMessageType type;
    private String content;
    private OffsetDateTime createdAt;

    // 정적 팩토리
    public static ChatMessageBroadcastResponse from(ChatMessage m) {
        return new ChatMessageBroadcastResponse(
                m.getId(),
                m.getRoomId(),
                m.getUserId(),
                m.getType(),
                m.getContent(),
                m.getCreatedAt()
        );
    }
}
