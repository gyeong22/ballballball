package com.mandarin.backend.companion.embedding.entity;

import com.mandarin.backend.common.ai.embedding.dto.EmbeddingResult;
import com.pgvector.PGvector;
import io.hypersistence.utils.hibernate.type.array.FloatArrayType;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.annotations.Type;
import org.hibernate.type.SqlTypes;
import java.time.OffsetDateTime;

@Entity
@Table(name = "companion_content_embedding")
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Builder
public class CompanionContentEmbedding {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long companionContentEmbeddingId;

    private Long companionId;

    private String embeddingModel;

    private OffsetDateTime createdAt;

    private OffsetDateTime updatedAt;

    private String contentHash;

    public void updateContent(EmbeddingResult result){
        this.updatedAt = OffsetDateTime.now();
        this.contentHash = result.contentHash();
    }

}
