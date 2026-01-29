package com.mandarin.backend.recommendation.repository;

import com.pgvector.PGvector;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
@RequiredArgsConstructor
public class CompanionProfileEmbeddingJdbcRepository {
    private final JdbcTemplate jdbcTemplate;

    public float[] getAvgEmbedding(Long companionId) {
        return jdbcTemplate.execute((java.sql.Connection conn) -> {
            ((org.postgresql.PGConnection) conn).addDataType("vector", PGvector.class);

            try (var ps = conn.prepareStatement("""
                SELECT companion_avg_embedding
                FROM companion_profile_embedding
                WHERE companion_id = ?
            """)) {
                ps.setLong(1, companionId);
                try (var rs = ps.executeQuery()) {
                    if (!rs.next()) return null;
                    PGvector v = (PGvector) rs.getObject(1);
                    return v.toArray();
                }
            }
        });
    }
}
