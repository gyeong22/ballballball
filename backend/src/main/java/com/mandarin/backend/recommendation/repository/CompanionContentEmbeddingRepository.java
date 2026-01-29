package com.mandarin.backend.recommendation.repository;

import com.mandarin.backend.companion.embedding.entity.CompanionContentEmbedding;
import io.lettuce.core.dynamic.annotation.Param;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

public interface CompanionContentEmbeddingRepository
        extends JpaRepository<CompanionContentEmbedding, Long> {

//    @Query("select c.embedding from CompanionContentEmbedding c where c.companionId = :companionId")
    float[] findEmbeddingByCompanionId(@Param("companionId") Long companionId);
//
//    @Query("select c.embeddingModel from CompanionContentEmbedding c where c.companionId = :companionId")
    String findEmbeddingModelByCompanionId(@Param("companionId") Long companionId);
}
