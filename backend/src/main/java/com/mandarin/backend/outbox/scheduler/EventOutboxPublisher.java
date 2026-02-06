package com.mandarin.backend.outbox.scheduler;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.mandarin.backend.outbox.dto.OutboxMessage;
import com.mandarin.backend.outbox.dto.OutboxPublishTransaction;
import com.mandarin.backend.outbox.entity.EventOutbox;
import com.mandarin.backend.outbox.repository.EventOutboxJdbcRepository;
import com.mandarin.backend.notification.config.KafkaConfig;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Slf4j
@Component
@RequiredArgsConstructor
public class EventOutboxPublisher {

    private final EventOutboxJdbcRepository jdbcRepository;
    private final KafkaTemplate<String, OutboxMessage> kafkaTemplate;
    private final ObjectMapper objectMapper;
    private final OutboxPublishTransaction publishTx;

    @Scheduled(fixedDelayString = "${outbox.publish-interval-ms:3000}")
    public void publishLoop() {
        List<EventOutbox> events = publishTx.lockBatch(100);
        for (EventOutbox event : events) {
            publishTx.publishOne(event); // 하나씩 처리
        }
    }
}