package com.mandarin.backend.notification.service;

import com.mandarin.backend.notification.dto.NotificationEvent;
import com.mandarin.backend.notification.dto.NotificationResponse;
import com.mandarin.backend.notification.entity.Notification;
import com.mandarin.backend.notification.repository.NotificationRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class NotificationServiceImpl implements NotificationService {

    private final NotificationRepository notificationRepository;

    @Override
    @Transactional
    public NotificationResponse save(NotificationEvent event) {
        Notification notification = Notification.of(
                event.getReceiverId(),
                event.getSenderId(),
                event.getType(),
                event.getReferenceId(),
                event.getMessage()
        );
        Notification saved = notificationRepository.save(notification);
        return NotificationResponse.of(saved);
    }

    @Override
    @Transactional(readOnly = true)
    public List<NotificationResponse> getNotifications(Long userId, Long cursor, int size) {
        List<Notification> notifications;
        if (cursor == null) {
            notifications = notificationRepository.findByReceiverIdWithLimit(userId, size);
        } else {
            notifications = notificationRepository.findByReceiverIdWithCursor(userId, cursor, size);
        }
        return notifications.stream()
                .map(NotificationResponse::of)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public long getUnreadCount(Long userId) {
        return notificationRepository.countByReceiverIdAndIsReadFalse(userId);
    }

    @Override
    @Transactional
    public void markAsRead(Long userId, Long notificationId) {
        Notification notification = notificationRepository.findById(notificationId)
                .orElseThrow(() -> new IllegalArgumentException("알림을 찾을 수 없습니다."));
        if (!notification.getReceiverId().equals(userId)) {
            throw new IllegalArgumentException("본인의 알림만 읽음 처리할 수 있습니다.");
        }
        notification.markAsRead();
    }

    @Override
    @Transactional
    public void markAllAsRead(Long userId) {
        notificationRepository.markAllAsReadByReceiverId(userId);
    }
}
