package com.mandarin.backend.companion.embedding.service;



public interface CompanionEmbService {

    void createContentEmb(Long companionId, String text);

    void updateContentEmb(Long companionId, String text);

    void createProfileEmb(Long companionId, Long userId, int count, String ver);

    void updateProfileEmbOnJoin(Long companionId, Long userId, int count, String ver);

    String contentTemplate(String title, String content, String [] tags);

    void updateProfileEmbOnLeave(Long companionId, Long userId, int count, String ver);


}
