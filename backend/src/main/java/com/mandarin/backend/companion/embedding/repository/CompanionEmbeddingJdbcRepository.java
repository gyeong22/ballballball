package com.mandarin.backend.companion.embedding.repository;

import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
@RequiredArgsConstructor
public class CompanionEmbeddingJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    public void updateEmbedding(Long companionId, float[] embedding) {
        jdbcTemplate.update(
                """
                UPDATE companion_content_embedding
                SET embedding = ?::vector,
                    updated_at = now()
                WHERE companion_id = ?
                """,
                ps -> {
                    ps.setObject(1, embedding);
                    ps.setLong(2, companionId);
                }
        );
    }
}
