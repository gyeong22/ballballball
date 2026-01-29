package com.mandarin.backend.recommendation.repository;

import com.mandarin.backend.recommendation.entity.PostEmbedding;
import io.lettuce.core.dynamic.annotation.Param;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

public interface PostEmbeddingRepository extends JpaRepository<PostEmbedding, Long> {

//    @Query("select p.embedding from PostEmbedding p where p.postId = :postId")
    float[] findEmbeddingByPostId(@Param("postId") Long postId);

//    @Query("select p.embeddingModel from PostEmbedding p where p.postId = :postId")
    String findEmbeddingModelByPostId(@Param("postId") Long postId);
}
