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
@Table(name = "companion_content_embedding")
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Builder
public class CompanionContentEmbedding {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long companionContentEmbedding;

    private Long companionId;

    @Type(FloatArrayType.class)
    @Column(columnDefinition = "vector(1536)")
    private float[] embedding;

    private String embeddingModel;

    private OffsetDateTime createdAt;

    private OffsetDateTime updatedAt;

    private String contentHash;

    public void updateContent(EmbeddingResult result){
        this.embedding = result.embedding();
        this.updatedAt = OffsetDateTime.now();
        this.contentHash = result.contentHash();
    }

}
