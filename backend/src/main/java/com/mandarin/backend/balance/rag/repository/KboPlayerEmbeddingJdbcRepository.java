package com.mandarin.backend.balance.rag.repository;

import com.mandarin.backend.kbo.entity.KboPlayer;
import com.mandarin.backend.kbo.entity.KboPlayerStatus;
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
public class KboPlayerEmbeddingJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    public boolean existsCurrentEmbedding(Long playerId, String contentHash) {
        String sql = """
                SELECT EXISTS (
                    SELECT 1
                    FROM kbo_player_embedding
                    WHERE player_id = ?
                      AND content_hash = ?
                )
                """;
        Boolean exists = jdbcTemplate.queryForObject(sql, Boolean.class, playerId, contentHash);
        return Boolean.TRUE.equals(exists);
    }

    public void upsert(Long playerId, float[] embedding, String embeddingModel, String contentHash) {
        String sql = """
                INSERT INTO kbo_player_embedding (
                    player_id, embedding, embedding_model, content_hash, created_at, updated_at
                )
                VALUES (?, ?::vector, ?, ?, now(), now())
                ON CONFLICT (player_id)
                DO UPDATE SET
                    embedding = EXCLUDED.embedding,
                    embedding_model = EXCLUDED.embedding_model,
                    content_hash = EXCLUDED.content_hash,
                    updated_at = now()
                """;
        jdbcTemplate.update(sql, playerId, new PGvector(embedding), embeddingModel, contentHash);
    }

    public List<KboPlayer> findTopKActivePlayersBySimilarity(String team, float[] queryEmbedding, int topK) {
        return jdbcTemplate.execute((Connection conn) -> {
            PGConnection pgConn = conn.unwrap(PGConnection.class);
            pgConn.addDataType("vector", PGvector.class);

            String sql = """
                    SELECT
                        p.player_id,
                        p.name,
                        p.team,
                        p.back_number,
                        p.position,
                        p.status,
                        p.source,
                        p.created_at,
                        p.updated_at
                    FROM kbo_player p
                    JOIN kbo_player_embedding e ON e.player_id = p.player_id
                    WHERE p.team = ?
                      AND p.status = 'ACTIVE'
                    ORDER BY e.embedding <=> ?::vector
                    LIMIT ?
                    """;

            try (var ps = conn.prepareStatement(sql)) {
                ps.setString(1, team);
                ps.setObject(2, new PGvector(queryEmbedding));
                ps.setInt(3, topK);

                try (var rs = ps.executeQuery()) {
                    List<KboPlayer> players = new ArrayList<>();
                    while (rs.next()) {
                        KboPlayer player = new KboPlayer(
                                rs.getLong("player_id"),
                                rs.getString("name"),
                                rs.getString("team"),
                                (Integer) rs.getObject("back_number"),
                                rs.getString("position"),
                                KboPlayerStatus.valueOf(rs.getString("status")),
                                rs.getString("source"),
                                rs.getObject("created_at", java.time.OffsetDateTime.class),
                                rs.getObject("updated_at", java.time.OffsetDateTime.class)
                        );
                        players.add(player);
                    }
                    return players;
                }
            }
        });
    }
}
