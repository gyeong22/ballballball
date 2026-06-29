package com.mandarin.backend.balance.rag.repository;

import com.pgvector.PGvector;
import lombok.RequiredArgsConstructor;
import org.postgresql.PGConnection;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.util.ArrayList;
import java.util.List;

@Repository
@RequiredArgsConstructor
public class BalanceGameEmbeddingJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    public void upsert(Long postId, float[] embedding, String embeddingModel, String contentHash) {
        String sql = """
                INSERT INTO balance_game_embedding (
                    post_id, embedding, embedding_model, content_hash, created_at, updated_at
                )
                VALUES (?, ?::vector, ?, ?, now(), now())
                ON CONFLICT (post_id)
                DO UPDATE SET
                    embedding = EXCLUDED.embedding,
                    embedding_model = EXCLUDED.embedding_model,
                    content_hash = EXCLUDED.content_hash,
                    updated_at = now()
                """;
        jdbcTemplate.update(sql, postId, new PGvector(embedding), embeddingModel, contentHash);
    }

    public List<String> findSimilarQuestions(float[] queryEmbedding, int topK) {
        return jdbcTemplate.execute((Connection conn) -> {
            PGConnection pgConn = conn.unwrap(PGConnection.class);
            pgConn.addDataType("vector", PGvector.class);

            String sql = """
                    SELECT bg.question
                    FROM balance_game bg
                    JOIN balance_game_embedding e ON e.post_id = bg.post_id
                    ORDER BY e.embedding <=> ?::vector
                    LIMIT ?
                    """;

            try (var ps = conn.prepareStatement(sql)) {
                ps.setObject(1, new PGvector(queryEmbedding));
                ps.setInt(2, topK);

                try (var rs = ps.executeQuery()) {
                    List<String> questions = new ArrayList<>();
                    while (rs.next()) {
                        questions.add(rs.getString("question"));
                    }
                    return questions;
                }
            }
        });
    }
}
