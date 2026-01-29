package com.mandarin.backend.user.embedding.service;

public interface UserEmbService {
    void createUserEmb(Long userId, String text);

    void createUserEmbeddingFromOnboarding(Long userId);
}
