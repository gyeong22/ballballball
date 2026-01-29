package com.mandarin.backend.chat.dto;

import lombok.Builder;
import lombok.Getter;

import java.util.List;

@Getter
@Builder
public class ChatMessagePageResponse {
    private List<ChatMessageListItem> items;

    /**
     * 다음 요청에서 cursor로 넣을 값.
     * 더 가져올 게 없으면 null
     */
    private Long nextCursor;
}
