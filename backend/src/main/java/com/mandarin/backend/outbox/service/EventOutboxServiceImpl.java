package com.mandarin.backend.outbox.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.mandarin.backend.outbox.entity.EventOutbox;
import com.mandarin.backend.outbox.repository.EventOutboxRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.OffsetDateTime;

@Service
@RequiredArgsConstructor
public class EventOutboxServiceImpl implements EventOutboxService {

    private final EventOutboxRepository repository;
    private final ObjectMapper objectMapper;

    @Transactional
    @Override
    public void enqueue(String aggregateType, Long aggregateId, String eventType, JsonNode payload) {
        try {
            String payloadJson = objectMapper.writeValueAsString(payload);
            EventOutbox event = EventOutbox.builder()
                    .aggregateType(aggregateType)
                    .aggregateId(aggregateId)
                    .eventType(eventType)
                    .payload(payloadJson)
                    .published(false)
                    .build();

            repository.save(event);
        } catch (Exception e) {
            throw new IllegalStateException("Failed to serialize outbox payload", e);
        }
    }

    @Override
    public ObjectNode payload(ObjectNode builder) {
        return builder;
    }

    @Override
    public ObjectNode newPayload() {
        return objectMapper.createObjectNode();
    }
}
