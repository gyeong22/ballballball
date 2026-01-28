package com.mandarin.backend.chat.dto;

import java.time.OffsetDateTime;

public record ChatRoomListItemResponse(
        Long roomId,
        String roomType,
        String title,
        String roomStatus,

        Long lastMessageId,
        Long lastMessageUserId,
        String lastMessageType,
        String lastMessageContent,
        OffsetDateTime lastMessageCreatedAt,

        Long unreadCount
) {
    public static ChatRoomListItemResponse from(ChatRoomListItemProjection p) {
        return new ChatRoomListItemResponse(
                p.getRoomId(),
                p.getRoomType(),
                p.getTitle(),
                p.getRoomStatus(),
                p.getLastMessageId(),
                p.getLastMessageUserId(),
                p.getLastMessageType(),
                p.getLastMessageContent(),
                p.getLastMessageCreatedAt(),
                p.getUnreadCount()
        );
    }
}
