package com.mandarin.backend.chat.dto;


import java.time.OffsetDateTime;


public record ChatRoomMemberListItemResponse(
        Long userId,
        String nickname,
        String profileImageUrl,
        String role,
        String status,
        Long lastReadMessageId,
        OffsetDateTime joinedAt
) {
}
