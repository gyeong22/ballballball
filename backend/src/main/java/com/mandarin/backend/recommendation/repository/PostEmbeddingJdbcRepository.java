package com.mandarin.backend.recommendation.repository;

import com.pgvector.PGvector;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
@RequiredArgsConstructor
public class PostEmbeddingJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    public float[] getEmbedding(Long postId) {

        return jdbcTemplate.execute(
                (java.sql.Connection conn) -> {

                    ((org.postgresql.PGConnection) conn)
                            .addDataType("vector", PGvector.class);

                    try (var ps = conn.prepareStatement(
                            "SELECT embedding FROM post_embedding WHERE post_id = ?")) {

                        ps.setLong(1, postId);

                        try (var rs = ps.executeQuery()) {
                            if (!rs.next()) return null;

                            PGvector v = (PGvector) rs.getObject("embedding");
                            return v.toArray();
                        }
                    }
                }
        );
    }
}
