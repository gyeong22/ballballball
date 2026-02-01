package com.mandarin.backend.chat.dto;

import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
public class ChatSendRequest {
    private String content;
    private Long senderId; // TODO: 오늘은 임시 허용(나중에 principal로 교체)
}
