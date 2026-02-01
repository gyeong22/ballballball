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

    private String embeddingModel;

    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private OffsetDateTime createdAt;

    @UpdateTimestamp
    @Column(name = "updated_at")
    private OffsetDateTime updatedAt;

    private String userHash;

    public void updateEmbedding(String model) {
        this.embeddingModel = model;
    }
}
