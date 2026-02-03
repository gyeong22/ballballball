package com.mandarin.backend.notification.consumer;

import com.mandarin.backend.notification.config.KafkaConfig;
import com.mandarin.backend.notification.dto.NotificationEvent;
import com.mandarin.backend.notification.entity.NotificationType;
import com.mandarin.backend.notification.service.FcmService;
import com.mandarin.backend.notification.service.NotificationService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Component;

@Slf4j
@Component
@RequiredArgsConstructor
public class NotificationConsumer {

    private final NotificationService notificationService;
    private final FcmService fcmService;

    @KafkaListener(topics = KafkaConfig.NOTIFICATION_TOPIC, groupId = "notification-group")
    public void consume(NotificationEvent event) {
        log.info("Notification event received: type={}, receiver={}", event.getType(), event.getReceiverId());

        // 1. DB 저장
        notificationService.save(event);

        // 2. FCM 푸시 전송
        fcmService.send(event);
    }

}
