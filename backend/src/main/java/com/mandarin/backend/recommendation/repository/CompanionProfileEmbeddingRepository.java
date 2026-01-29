package com.mandarin.backend.recommendation.repository;

import com.mandarin.backend.companion.embedding.entity.CompanionProfileEmbedding;
import io.lettuce.core.dynamic.annotation.Param;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

public interface CompanionProfileEmbeddingRepository
        extends JpaRepository<CompanionProfileEmbedding, Long> {

//    @Query("select c.companionAvgEmbedding from CompanionProfileEmbedding c where c.companionId = :companionId")
    float[] findAvgEmbeddingByCompanionId(@Param("companionId") Long companionId);
//
//    @Query("select c.embeddingModel from CompanionProfileEmbedding c where c.companionId = :companionId")
    String findEmbeddingModelByCompanionId(@Param("companionId") Long companionId);
}
