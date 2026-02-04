package com.mandarin.backend.notification.dto;

import com.mandarin.backend.notification.entity.NotificationType;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class NotificationEvent {

    private Long receiverId;
    private Long senderId;
    private NotificationType type;
    private Long referenceId;
    private String message;
}
