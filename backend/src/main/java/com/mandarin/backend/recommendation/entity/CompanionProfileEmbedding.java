package com.mandarin.backend.recommendation.entity;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.Array;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.annotations.UpdateTimestamp;
import org.hibernate.type.SqlTypes;

import java.time.OffsetDateTime;

//@Entity
//@Table(name="companion_profile_embedding")
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Getter
@Builder
public class CompanionProfileEmbedding { // extends BaseEntity하면 편함

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "companion_profile_id")
    private Long companionProfileId;

    @Column(name = "companion_id", nullable = false)
    private Long companionId;

    @JdbcTypeCode(SqlTypes.VECTOR)
    @Array(length = 1536)
    @Column(name = "companion_avg_embedding", columnDefinition = "vector(1536)", nullable = false)
    private float[] companionAvgEmbedding;

    private String embeddingModel;

    private Long companionAvgEmbeddingCount;

    @UpdateTimestamp
    @Column(name = "updated_at")
    private OffsetDateTime updatedAt;

    private String recipeVersion;

    public void updateEmbedding(float[] companionAvgEmbedding, String model, Long count, String recipeVersion) {
        this.companionAvgEmbedding = companionAvgEmbedding;
        this.embeddingModel = model;
        this.companionAvgEmbeddingCount = count;
        this.recipeVersion = recipeVersion;
    }
}
