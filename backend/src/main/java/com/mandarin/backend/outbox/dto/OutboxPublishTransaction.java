package com.mandarin.backend.outbox.dto;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.mandarin.backend.notification.config.KafkaConfig;
import com.mandarin.backend.outbox.entity.EventOutbox;
import com.mandarin.backend.outbox.repository.EventOutboxJdbcRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Component
@RequiredArgsConstructor
@Slf4j
public class OutboxPublishTransaction {
    private final EventOutboxJdbcRepository jdbcRepository;
    private final KafkaTemplate<String, OutboxMessage> kafkaTemplate;
    private final ObjectMapper objectMapper;

    @Transactional
    public List<EventOutbox> lockBatch(int limit) {
        return jdbcRepository.lockUnpublishedBatch(limit);
    }

    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void publishOne(EventOutbox event) {
        try {
            JsonNode payload = objectMapper.readTree(event.getPayload());
            OutboxMessage message = new OutboxMessage(
                    event.getAggregateType(),
                    event.getAggregateId(),
                    event.getEventType(),
                    payload
            );

            String key = event.getAggregateType() + ":" + event.getAggregateId();

            // 여기서는 get() 유지해도 됨 (단, 1건 트랜잭션이라 락 오래 안 잡음)
            kafkaTemplate.send(KafkaConfig.EMBEDDING_TOPIC, key, message).get();

            jdbcRepository.markPublished(event.getId());
        } catch (Exception e) {
            log.error("아웃박스 발행에 실패했습니다. id={}, type={}, aggType={}, aggId={}",
                    event.getId(), event.getEventType(), event.getAggregateType(), event.getAggregateId(), e);
        }
    }
}
