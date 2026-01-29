package com.mandarin.backend.recommendation.repository;

import com.pgvector.PGvector;
import lombok.RequiredArgsConstructor;
import org.postgresql.PGConnection;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Connection;

@Repository
@RequiredArgsConstructor
public class PostEmbeddingJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    private static void registerVectorType(Connection conn) throws Exception {
        PGConnection pgConn = conn.unwrap(PGConnection.class);
        pgConn.addDataType("vector", PGvector.class);
    }

    public float[] getEmbedding(Long postId) {
        return jdbcTemplate.execute((Connection conn) -> {
            try {
                registerVectorType(conn);
            } catch (Exception e) {
                throw new RuntimeException(e);
            }

            try (var ps = conn.prepareStatement(
                    "SELECT embedding FROM post_embedding WHERE post_id = ?")) {

                ps.setLong(1, postId);

                try (var rs = ps.executeQuery()) {
                    if (!rs.next()) return null;

                    PGvector v = rs.getObject("embedding", PGvector.class);
                    return v == null ? null : v.toArray();
                }
            }
        });
    }

    public void upsertEmbedding(Long postId, float[] embedding, String contentHash) {
        String modelName = "text-embedding-3-small";
        jdbcTemplate.update("""
        INSERT INTO post_embedding(post_id, embedding, embedding_model, created_at, updated_at, content_hash)
        VALUES (?, ?::vector, ?, now(), now(), ?)
        ON CONFLICT (post_id)
        DO UPDATE SET
            embedding = EXCLUDED.embedding,
            embedding_model = EXCLUDED.embedding_model,
            updated_at = now()
        """, ps -> {
            ps.setLong(1, postId);
            ps.setObject(2, new PGvector(embedding));
            ps.setString(3, modelName);
            ps.setString(4, contentHash);
        });
    }
}
