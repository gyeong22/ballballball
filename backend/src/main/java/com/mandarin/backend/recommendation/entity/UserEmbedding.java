package com.mandarin.backend.recommendation.entity;

import io.hypersistence.utils.hibernate.type.array.FloatArrayType;
import io.netty.handler.codec.socksx.v4.Socks4CommandRequest;
import jakarta.persistence.*;
import jakarta.persistence.Table;
import lombok.*;
import org.hibernate.annotations.*;
import org.hibernate.type.SqlTypes;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.LastModifiedDate;

import java.time.OffsetDateTime;

@Entity
@Table(name="user_embedding")
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Getter
@Builder
public class UserEmbedding { // extends BaseEntity하면 편함
    @Id
    private Long userId;

    @JdbcTypeCode(SqlTypes.VECTOR)
    @Array(length = 1536)
    @Column(name = "embedding", columnDefinition = "vector(1536)", nullable = false) // 지금 쓰는 모델의 임베딩 차원...
    private float[] embedding;

    private String embeddingModel;

    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private OffsetDateTime createdAt;

    @UpdateTimestamp
    @Column(name = "updated_at")
    private OffsetDateTime updatedAt;

    private String userHash;

    public void updateEmbedding(float[] embedding, String model) {
        this.embedding = embedding;
        this.embeddingModel = model;
    }
}
