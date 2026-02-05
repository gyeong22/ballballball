package com.mandarin.backend.outbox.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class EmbeddingEvent {
    private EmbeddingEventType type;
    private Long targetId;
    private String text;
}
