package com.mandarin.backend.common.ai.embedding.dto;

public record EmbeddingResult() {
    static float[] embedding;
    static String embeddingModel;
    static String content_hash;
}
