package com.mandarin.backend.notification.dto;

import com.mandarin.backend.notification.entity.Notification;
import com.mandarin.backend.notification.entity.NotificationType;
import lombok.Getter;

import java.time.OffsetDateTime;

@Getter
public class NotificationResponse {

    private final Long notificationId;
    private final Long senderId;
    private final NotificationType type;
    private final Long referenceId;
    private final String message;
    private final boolean isRead;
    private final OffsetDateTime createdAt;

    private NotificationResponse(Long notificationId, Long senderId,
                                 NotificationType type, Long referenceId,
                                 String message, boolean isRead,
                                 OffsetDateTime createdAt) {
        this.notificationId = notificationId;
        this.senderId = senderId;
        this.type = type;
        this.referenceId = referenceId;
        this.message = message;
        this.isRead = isRead;
        this.createdAt = createdAt;
    }

    public static NotificationResponse of(Notification notification) {
        return new NotificationResponse(
                notification.getId(),
                notification.getSenderId(),
                notification.getType(),
                notification.getReferenceId(),
                notification.getMessage(),
                notification.isRead(),
                notification.getCreatedAt()
        );
    }
}
