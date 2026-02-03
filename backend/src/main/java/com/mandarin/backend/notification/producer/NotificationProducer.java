package com.mandarin.backend.notification.producer;

import com.mandarin.backend.notification.config.KafkaConfig;
import com.mandarin.backend.notification.dto.NotificationEvent;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Component;

@Slf4j
@Component
@RequiredArgsConstructor
public class NotificationProducer {

    private final KafkaTemplate<String, NotificationEvent> kafkaTemplate;

    public void send(NotificationEvent event) {
        kafkaTemplate.send(KafkaConfig.NOTIFICATION_TOPIC, String.valueOf(event.getReceiverId()), event);
        log.info("Notification event sent: type={}, receiver={}", event.getType(), event.getReceiverId());
    }
}
