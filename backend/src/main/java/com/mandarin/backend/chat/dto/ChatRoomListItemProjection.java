package com.mandarin.backend.chat.dto;

import java.time.OffsetDateTime;

public interface ChatRoomListItemProjection {
    Long getRoomId();
    String getRoomType();
    String getTitle();
    String getRoomStatus();

    Long getLastMessageId();
    Long getLastMessageUserId();
    String getLastMessageType();
    String getLastMessageContent();
    OffsetDateTime getLastMessageCreatedAt();

    Long getUnreadCount();
}
