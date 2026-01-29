package com.mandarin.backend.recommendation.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.*;
import org.hibernate.annotations.Array;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.annotations.UpdateTimestamp;
import org.hibernate.type.SqlTypes;

import java.time.OffsetDateTime;

//@Entity
//@Table(name="companion_content_embedding")
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Getter
@Builder
public class CompanionContentEmbedding { // extends BaseEntity하면 편함
    @Id
    private Long companionId;

    @JdbcTypeCode(SqlTypes.VECTOR)
    @Array(length = 1536)
    @Column(name = "embedding", columnDefinition = "vector(1536)", nullable = false) // 지금 쓰는 모델의 임베딩 차원...
    private float[] embedding;

    private String embeddingModel;

//    @CreationTimestamp
//    @Column(name = "created_at", updatable = false)
//    private OffsetDateTime createdAt;
//
//    @UpdateTimestamp
//    @Column(name = "updated_at")
//    private OffsetDateTime updatedAt;

    private String userHash;

    public void updateEmbedding(float[] embedding, String model) {
        this.embedding = embedding;
        this.embeddingModel = model;
    }

}
