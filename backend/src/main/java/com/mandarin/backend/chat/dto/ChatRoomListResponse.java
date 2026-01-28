package com.mandarin.backend.chat.dto;

import java.util.List;

public record ChatRoomListResponse(
        List<ChatRoomListItemResponse> items,
        Long nextCursor
) {
    public static ChatRoomListResponse of(List<ChatRoomListItemResponse> items) {
        if (items == null || items.isEmpty()) {
            return new ChatRoomListResponse(List.of(), null);
        }

        Long nextCursor = items.get(items.size() - 1).lastMessageId();
        return new ChatRoomListResponse(items, nextCursor);
    }
}
