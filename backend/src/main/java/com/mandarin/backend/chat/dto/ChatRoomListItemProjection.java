package com.mandarin.backend.chat.dto;

import java.time.OffsetDateTime;
import java.util.List;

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

    List<ChatRoomListItemProjection> findMyChatRooms(Long userId);

    Long getUnreadCount();
}
