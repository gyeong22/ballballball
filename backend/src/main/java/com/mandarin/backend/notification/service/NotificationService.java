package com.mandarin.backend.notification.service;

import com.mandarin.backend.notification.dto.NotificationEvent;
import com.mandarin.backend.notification.dto.NotificationResponse;

import java.util.List;

public interface NotificationService {

    NotificationResponse save(NotificationEvent event);

    List<NotificationResponse> getNotifications(Long userId, Long cursor, int size);

    long getUnreadCount(Long userId);

    void markAsRead(Long userId, Long notificationId);

    void markAllAsRead(Long userId);
}
