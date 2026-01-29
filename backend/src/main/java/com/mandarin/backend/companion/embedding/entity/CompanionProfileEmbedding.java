package com.mandarin.backend.companion.embedding.entity;

import com.mandarin.backend.common.ai.embedding.dto.EmbeddingResult;
import io.hypersistence.utils.hibernate.type.array.FloatArrayType;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.Type;

import java.time.OffsetDateTime;

@Entity
@Table(name = "companion_profile_embedding")
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Builder
public class CompanionProfileEmbedding {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long companionProfileId;

    private Long companionId;

    @Type(FloatArrayType.class)
    @Column(columnDefinition = "vector(1536)")
    private float[] companionAvgEmbedding;

    private String embeddingModel;

    private int companionAvgEmbeddingCount;

    private OffsetDateTime updatedAt;

    private String recipeVersion;

    public void updateProfile(EmbeddingResult result, int count, String recipeVersion){
        this.companionAvgEmbedding = result.embedding();
        this.embeddingModel = result.embeddingModel();
        this.companionAvgEmbeddingCount = count;
        this.updatedAt = OffsetDateTime.now();
        this.recipeVersion = recipeVersion;
    }

}
