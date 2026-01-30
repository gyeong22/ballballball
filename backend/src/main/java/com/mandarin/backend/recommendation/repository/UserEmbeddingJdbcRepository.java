package com.mandarin.backend.recommendation.repository;

import com.mandarin.backend.recommendation.entity.UserEmbedding;
import com.pgvector.PGvector;
import jakarta.persistence.LockModeType;
import lombok.RequiredArgsConstructor;
import org.postgresql.PGConnection;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.util.Optional;

@Repository
@RequiredArgsConstructor
public class UserEmbeddingJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    public void updateEmbedding(Long userId, float[] embedding) {
        jdbcTemplate.update(
                """
                UPDATE user_embedding
                SET embedding = ?::vector,
                    updated_at = now()
                WHERE user_id = ?
                """,
                ps -> {
                    ps.setObject(1, embedding);
                    ps.setLong(2, userId);
                }
        );
    }

    public void upsertEmbedding(Long userId, float[] embedding) {
        String modelName = "text-embedding-3-small";
        jdbcTemplate.update("""
        INSERT INTO user_embedding(user_id, embedding, embedding_model, created_at, updated_at)
        VALUES (?, ?::vector, ?, now(), now())
        ON CONFLICT (user_id)
        DO UPDATE SET
            embedding = EXCLUDED.embedding,
            embedding_model = EXCLUDED.embedding_model,
            updated_at = now()
        """, ps -> {
            ps.setLong(1, userId);
            ps.setObject(2, new com.pgvector.PGvector(embedding));
            ps.setString(3, modelName);
        });
    }

    public float[] getEmbedding(Long userId) {
        return jdbcTemplate.execute((Connection conn) -> {
            PGConnection pgConn = conn.unwrap(PGConnection.class); // ✅ 캐스팅 X
            pgConn.addDataType("vector", PGvector.class);

            try (var ps = conn.prepareStatement("""
                SELECT embedding
                FROM user_embedding
                WHERE user_id = ?
            """)) {
                ps.setLong(1, userId);

                try (var rs = ps.executeQuery()) {
                    if (!rs.next()) return null;

                    PGvector v = rs.getObject("embedding", PGvector.class); // ✅ 안전
                    return v == null ? null : v.toArray();
                }
            }
        });
    }


}
