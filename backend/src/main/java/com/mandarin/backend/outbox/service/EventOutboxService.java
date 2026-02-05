package com.mandarin.backend.outbox.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.node.ObjectNode;

public interface EventOutboxService {
    void enqueue(String aggregateType, Long aggregateId, String eventType, JsonNode payload);

    ObjectNode payload(ObjectNode builder);

    ObjectNode newPayload();
}
