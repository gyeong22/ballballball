package com.mandarin.backend.chat.dto;

import java.time.OffsetDateTime;
import java.time.ZoneOffset;

public record ChatRoomListItemResponse(
        Long roomId,
        String roomType,
        String title,
        String roomStatus,

        Long lastMessageId,
        Long lastMessageUserId,
        String lastMessageUserNickname,
        String lastMessageUserProfileImageUrl,
        String lastMessageType,
        String lastMessageContent,
        OffsetDateTime lastMessageCreatedAt,

        Long unreadCount,

        Long companionId,
        String companionTitle,
        Integer memberCount,
        Integer maxParticipants
) {
    public static ChatRoomListItemResponse from(ChatRoomListItemProjection p) {
        return new ChatRoomListItemResponse(
                p.getRoomId(),
                p.getRoomType(),
                p.getTitle(),
                p.getRoomStatus(),
                p.getLastMessageId(),
                p.getLastMessageUserId(),
                p.getLastMessageUserNickname(),
                p.getLastMessageUserProfileImageUrl(),
                p.getLastMessageType(),
                p.getLastMessageContent(),
                p.getLastMessageCreatedAt() == null
                        ? null
                        : OffsetDateTime.ofInstant(p.getLastMessageCreatedAt(), ZoneOffset.UTC),
                p.getUnreadCount(),
                p.getCompanionId(),
                p.getCompanionTitle(),
                p.getMemberCount(),
                p.getMaxParticipants()
        );
    }
}
