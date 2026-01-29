package com.mandarin.backend.recommendation.repository;

import com.pgvector.PGvector;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Repository
@RequiredArgsConstructor
public class CompanionContentEmbeddingJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    public float[] getEmbedding(Long companionId) {

        return jdbcTemplate.execute(
                (java.sql.Connection conn) -> {

                    ((org.postgresql.PGConnection) conn)
                            .addDataType("vector", PGvector.class);

                    try (var ps = conn.prepareStatement(
                            "SELECT embedding FROM companion_content_embedding WHERE companion_id = ?")) {

                        ps.setLong(1, companionId);

                        try (var rs = ps.executeQuery()) {
                            if (!rs.next()) return null;

                            PGvector v = (PGvector) rs.getObject("embedding");
                            return v.toArray();
                        }
                    }
                }
        );
    }

    public Map<Long, float[]> getEmbeddings(List<Long> companionIds) {

        return jdbcTemplate.execute(
                (java.sql.Connection conn) -> {

                    ((org.postgresql.PGConnection) conn)
                            .addDataType("vector", PGvector.class);

                    Long[] ids = companionIds.toArray(new Long[0]);

                    try (var ps = conn.prepareStatement("""
                    SELECT companion_id, embedding
                    FROM companion_content_embedding
                    WHERE companion_id = ANY (?)
                    """)) {

                        var array = conn.createArrayOf("bigint", ids);
                        ps.setArray(1, array);

                        Map<Long, float[]> result = new HashMap<>();

                        try (var rs = ps.executeQuery()) {
                            while (rs.next()) {
                                long id = rs.getLong("companion_id");
                                PGvector v = (PGvector) rs.getObject("embedding");
                                result.put(id, v.toArray());
                            }
                        }
                        return result;
                    }
                }
        );
    }

}
