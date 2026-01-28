package com.mandarin.backend.chat.dto;

import java.util.List;

public record ChatRoomMemberListResponse(
        List<ChatRoomMemberListItemResponse> items
) {
    public static ChatRoomMemberListResponse
    of(List<ChatRoomMemberListItemResponse> items) {
        return new ChatRoomMemberListResponse(items == null ?
                List.of() : items);
    }
}
