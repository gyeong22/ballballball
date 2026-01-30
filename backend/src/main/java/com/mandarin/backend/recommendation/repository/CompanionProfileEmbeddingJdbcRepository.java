package com.mandarin.backend.recommendation.repository;

import com.pgvector.PGvector;
import lombok.RequiredArgsConstructor;
import org.postgresql.PGConnection;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Connection;

@Repository
@RequiredArgsConstructor
public class CompanionProfileEmbeddingJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    private static void registerVectorType(Connection conn) throws Exception {
        PGConnection pgConn = conn.unwrap(PGConnection.class);
        pgConn.addDataType("vector", PGvector.class);
    }

    public float[] getAvgEmbedding(Long companionId) {
        return jdbcTemplate.execute((Connection conn) -> {
            try {
                registerVectorType(conn);
            } catch (Exception e) {
                throw new RuntimeException(e);
            }

            try (var ps = conn.prepareStatement("""
                SELECT companion_avg_embedding
                FROM companion_profile_embedding
                WHERE companion_id = ?
            """)) {
                ps.setLong(1, companionId);

                try (var rs = ps.executeQuery()) {
                    if (!rs.next()) return null;

                    PGvector v = rs.getObject(1, PGvector.class);
                    return v == null ? null : v.toArray();
                }
            }
        });
    }
}
