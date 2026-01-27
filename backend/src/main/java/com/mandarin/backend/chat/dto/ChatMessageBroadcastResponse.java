package com.mandarin.backend.chat.dto;

import lombok.Builder;
import lombok.Getter;

import java.time.Instant;
import java.time.OffsetDateTime;

@Getter
@Builder
public class ChatMessageBroadcastResponse {
    private Long messageId;
    private Long roomId;
    private Long senderId;
    private String content;
    private OffsetDateTime createdAt;
}
