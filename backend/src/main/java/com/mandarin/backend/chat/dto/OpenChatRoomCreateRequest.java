package com.mandarin.backend.chat.dto;

import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
public class OpenChatRoomCreateRequest {
    private String title;
    private String description;
}
