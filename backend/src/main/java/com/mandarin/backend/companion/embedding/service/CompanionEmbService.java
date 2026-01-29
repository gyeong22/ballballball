package com.mandarin.backend.companion.embedding.service;



public interface CompanionEmbService {

    void createContentEmb(Long companionId, String text);

    void updateContentEmb(Long companionId, String text);

    void createProfileEmb(Long companionId, String text, int count, String ver);

    void updateProfileEmb(Long companionId, String text, int count, String ver);

    String embeddingTemplate(String title, String content, String [] tags);
}
