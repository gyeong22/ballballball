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

    public void upsertEmbedding(Long postId, float[] embedding, String contentHash) {
        String modelName = "text-embedding-3-small";
        jdbcTemplate.update("""
        INSERT INTO user_embedding(post_id, embedding, embedding_model, created_at, updated_at, content_hash)
        VALUES (?, ?::vector, ?, now(), now(), ?)
        ON CONFLICT (post_id)
        DO UPDATE SET
            embedding = EXCLUDED.embedding,
            embedding_model = EXCLUDED.embedding_model,
            updated_at = now()
        """, ps -> {
            ps.setLong(1, postId);
            ps.setObject(2, new com.pgvector.PGvector(embedding));
            ps.setString(3, modelName);
            ps.setString(4, contentHash);
        });
    }
}
