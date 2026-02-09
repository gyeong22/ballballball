package com.mandarin.backend.notification.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(name = "notification")
public class Notification extends BaseEntity {

    @Column(name = "receiver_id", nullable = false)
    private Long receiverId;

    @Column(name = "sender_id")
    private Long senderId;

    @Enumerated(EnumType.STRING)
    @Column(name = "type", nullable = false, length = 30)
    private NotificationType type;

    @Column(name = "reference_id")
    private Long referenceId;

    @Column(name = "message", nullable = false, columnDefinition = "text")
    private String message;

    @Column(name = "is_read", nullable = false)
    private boolean isRead;

    public static Notification of(Long receiverId, Long senderId,
                                  NotificationType type, Long referenceId,
                                  String message) {
        Notification n = new Notification();
        n.receiverId = receiverId;
        n.senderId = senderId;
        n.type = type;
        n.referenceId = referenceId;
        n.message = message;
        n.isRead = false;
        return n;
    }

    public void markAsRead() {
        this.isRead = true;
    }
}
