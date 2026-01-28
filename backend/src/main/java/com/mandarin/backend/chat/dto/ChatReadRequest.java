package com.mandarin.backend.chat.dto;

import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
public class ChatReadRequest {
    private Long lastReadMessageId; // 없으면 최신 메시지까지로 처리
}
