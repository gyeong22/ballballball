package com.mandarin.backend.common.ai.embedding.service;

import com.mandarin.backend.common.ai.embedding.dto.EmbeddingResult;

import java.security.NoSuchAlgorithmException;
import java.util.List;

public interface EmbeddingService {
    EmbeddingResult embed(String text) throws NoSuchAlgorithmException;
    List<EmbeddingResult> embedAll(List<String> texts);
}
