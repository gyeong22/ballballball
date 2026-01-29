package com.mandarin.backend.recommendation.repository;

import com.pgvector.PGvector;
import lombok.RequiredArgsConstructor;
import org.postgresql.PGConnection;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Repository
@RequiredArgsConstructor
public class CompanionContentEmbeddingJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    private static void registerVectorType(Connection conn) throws Exception {
        // 프록시 커넥션이므로 unwrap 해서 실제 PGConnection을 얻는다
        PGConnection pgConn = conn.unwrap(PGConnection.class);
        pgConn.addDataType("vector", PGvector.class);
    }

    public float[] getEmbedding(Long companionId) {
        return jdbcTemplate.execute((Connection conn) -> {
            try {
                registerVectorType(conn);
            } catch (Exception e) {
                throw new RuntimeException(e);
            }

            try (PreparedStatement ps = conn.prepareStatement(
                    "SELECT embedding FROM companion_content_embedding WHERE companion_id = ?")) {

                ps.setLong(1, companionId);

                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) return null;

                    PGvector v = rs.getObject("embedding", PGvector.class); // ✅ 더 안전
                    return v == null ? null : v.toArray();
                }
            }
        });
    }

    public Map<Long, float[]> getEmbeddings(List<Long> companionIds) {
        return jdbcTemplate.execute((Connection conn) -> {
            try {
                registerVectorType(conn);
            } catch (Exception e) {
                throw new RuntimeException(e);
            }

            Long[] ids = companionIds.toArray(new Long[0]);

            try (PreparedStatement ps = conn.prepareStatement("""
                    SELECT companion_id, embedding
                    FROM companion_content_embedding
                    WHERE companion_id = ANY (?)
                    """)) {

                ps.setArray(1, conn.createArrayOf("bigint", ids));

                Map<Long, float[]> result = new HashMap<>();

                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        long id = rs.getLong("companion_id");
                        PGvector v = rs.getObject("embedding", PGvector.class);
                        result.put(id, v == null ? null : v.toArray());
                    }
                }
                return result;
            }
        });
    }
}
