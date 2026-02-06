package com.mandarin.backend.chat.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class OpenChatRoomResponse {
    private Long roomId;
    private String title;
    private String description;
}
