package com.mandarin.backend.chat.dto;

import java.time.Instant;
import java.time.OffsetDateTime;
import java.util.List;

public interface ChatRoomListItemProjection {
    Long getRoomId();
    String getRoomType();
    String getTitle();
    String getRoomStatus();
    Long getLastReadMessageId();

    Long getLastMessageId();
    Long getLastMessageUserId();
    String getLastMessageUserNickname();
    String getLastMessageUserProfileImageUrl();
    String getLastMessageType();
    String getLastMessageContent();
    Instant getLastMessageCreatedAt();

    Long getUnreadCount();

    Long getCompanionId();
    String getCompanionTitle();
    Integer getMemberCount();
    Integer getMaxParticipants();
}
