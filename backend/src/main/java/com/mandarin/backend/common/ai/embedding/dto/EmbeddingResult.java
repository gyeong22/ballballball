package com.mandarin.backend.common.ai.embedding.dto;

public record EmbeddingResult(float[] embedding,
                              String embeddingModel,
                              String contentHash) {

}
