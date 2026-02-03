package com.mandarin.backend.chat.dto;

import lombok.Builder;
import lombok.Getter;

import java.time.OffsetDateTime;

@Getter
@Builder
public class ChatMessageListItem {
    private Long messageId;
    private Long senderId;
    private String nickname;
    private String profileImageUrl;
    private String content;
    private String type;
    private OffsetDateTime createdAt;
}
