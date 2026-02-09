package com.mandarin.backend.outbox.dto;

import com.fasterxml.jackson.databind.JsonNode;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class OutboxMessage {
    private String aggregateType;
    private Long aggregateId;
    private String eventType;
    private JsonNode payload;
}
