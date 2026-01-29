package com.mandarin.backend.companion.embedding.repository;

import com.pgvector.PGvector;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
@RequiredArgsConstructor
public class CompanionEmbeddingJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    public void updateContentEmbedding(Long companionId, float[] embedding) {

        String sql = """
            UPDATE companion_content_embedding
            SET embedding = ?::vector,
                updated_at = now()
            WHERE companion_id = ?
        """;

        jdbcTemplate.update(
                sql,
                new PGvector(embedding),
                companionId
        );
    }

    public void updateProfileEmbedding(Long companionId, float[] embedding) {

        String sql = """
            UPDATE companion_profile_embedding
            SET companion_avg_embedding = ?::vector,
                updated_at = now()
            WHERE companion_id = ?
        """;

        jdbcTemplate.update(
                sql,
                new PGvector(embedding),
                companionId
        );
    }
}
