package com.mandarin.backend.recommendation.repository;

import com.mandarin.backend.recommendation.dto.FeatureRow;
import com.pgvector.PGvector;
import lombok.RequiredArgsConstructor;
import org.postgresql.PGConnection;
import org.springframework.stereotype.Repository;
import org.springframework.jdbc.core.JdbcTemplate;

import java.sql.Connection;
import java.util.ArrayList;
import java.util.List;

@Repository
@RequiredArgsConstructor
public class RecommendationJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    public List<FeatureRow> findTopKFeatures(float[] userVec, int topK, Long userId) {
        if (userVec == null || userVec.length == 0) return List.of();
        if (topK <= 0) topK = 30;

        int finalTopK = topK;
        return jdbcTemplate.execute((Connection conn) -> {
            PGConnection pgConn = conn.unwrap(PGConnection.class);
            pgConn.addDataType("vector", PGvector.class);

            PGvector u = new PGvector(userVec);

            String sql = """
            SELECT
                c.companion_id AS companion_id,
        
                COALESCE(1 - (p.companion_avg_embedding <=> ?::vector), 0) AS sim_user_meeting_profile,
                COALESCE(1 - (cc.embedding              <=> ?::vector), 0) AS sim_user_meeting_content,
        
                COALESCE(p.companion_avg_embedding_count, 0)::int AS meeting_profile_count,
        
                (EXTRACT(EPOCH FROM (NOW() - c.created_at)) / 3600.0) AS meeting_age_hours,
        
                (c.max_participants - COALESCE(cp.current_participants, 0))::int AS remaining_slots
        
            FROM companions c
        
            LEFT JOIN (
                SELECT
                    companion_id,
                    COUNT(*)::int AS current_participants
                FROM companion_participant
                WHERE status = 'ACTIVE'
                GROUP BY companion_id
            ) cp
              ON cp.companion_id = c.companion_id
        
            LEFT JOIN companion_profile_embedding p
              ON p.companion_id = c.companion_id
        
            LEFT JOIN companion_content_embedding cc
              ON cc.companion_id = c.companion_id
        
            WHERE c.status = 'OPEN'
              AND (c.max_participants - COALESCE(cp.current_participants, 0)) > 0
              AND c.host_user_id <> ?
        
            ORDER BY GREATEST(
                COALESCE(1 - (p.companion_avg_embedding <=> ?::vector), 0),
                COALESCE(1 - (cc.embedding              <=> ?::vector), 0)
            ) DESC
            LIMIT ?
        """;


            try (var ps = conn.prepareStatement(sql)) {
                ps.setObject(1, u);
                ps.setObject(2, u);

                ps.setLong(3, userId);

                ps.setObject(4, u);
                ps.setObject(5, u);

                ps.setInt(6, finalTopK);

                try (var rs = ps.executeQuery()) {
                    List<FeatureRow> out = new ArrayList<>();
                    while (rs.next()) {
                        out.add(FeatureRow.builder()
                                .companionId(rs.getLong("companion_id"))
                                .simUserMeetingProfile(rs.getDouble("sim_user_meeting_profile"))
                                .simUserMeetingContent(rs.getDouble("sim_user_meeting_content"))
                                .meetingProfileCount(rs.getInt("meeting_profile_count"))
                                .meetingAgeHours(rs.getDouble("meeting_age_hours"))
                                .remainingSlots(rs.getInt("remaining_slots"))
                                .build());
                    }
                    return out;
                }
            }
        });
    }
}
