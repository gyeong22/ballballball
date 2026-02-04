package com.mandarin.backend.indoor.repository;

public interface IndoorLandmarkSimilarityRepository {
    Long getLandmarkId();
    Long getMapId();
    String getCanonicalText();
    String getAliases();
    Double getX();
    Double getY();
    Integer getPriority();
    String getImageKey();
    Double getYawDeg();
    Double getSimilarity();
}
