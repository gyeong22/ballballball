package com.mandarin.backend.recommendation.repository;

import com.mandarin.backend.recommendation.dto.FeatureRow;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.BatchPreparedStatementSetter;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@Repository
@RequiredArgsConstructor
public class RecommendImpressionJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    public void insertBatch(UUID requestId,
                            UUID sessionId,
                            long userId,
                            String algoVersion,
                            List<Long> topIds,
                            Map<Long, FeatureRow> rowMap,
                            Map<Long, Double> scoreMap) {

        String sql = """
            INSERT INTO recommend_impression (
                request_id, session_id, user_id, companion_id, position,
                sim_user_meeting_profile, sim_user_meeting_content,
                meeting_profile_count, meeting_age_hours, remaining_slots,
                fit_score, algo_version
            )
            VALUES (?, ?, ?, ?, ?,
                    ?, ?,
                    ?, ?, ?,
                    ?, ?)
        """;

        jdbcTemplate.batchUpdate(sql, new BatchPreparedStatementSetter() {
            @Override
            public void setValues(PreparedStatement ps, int i) throws SQLException, SQLException {
                Long companionId = topIds.get(i);
                FeatureRow fr = rowMap.get(companionId);
                double fitScore = scoreMap.getOrDefault(companionId, 0.0);

                double simP = (fr == null || fr.getSimUserMeetingProfile() == null) ? 0.0 : fr.getSimUserMeetingProfile();
                double simC = (fr == null || fr.getSimUserMeetingContent() == null) ? 0.0 : fr.getSimUserMeetingContent();
                int pc      = (fr == null || fr.getMeetingProfileCount() == null) ? 0 : fr.getMeetingProfileCount();
                double ageH = (fr == null || fr.getMeetingAgeHours() == null) ? 0.0 : fr.getMeetingAgeHours();
                int slots   = (fr == null || fr.getRemainingSlots() == null) ? 0 : fr.getRemainingSlots();

                ps.setObject(1, requestId);
                ps.setObject(2, sessionId);
                ps.setLong(3, userId);
                ps.setLong(4, companionId);
                ps.setInt(5, i + 1); // position: 1부터

                ps.setDouble(6, simP);
                ps.setDouble(7, simC);

                ps.setInt(8, pc);
                ps.setDouble(9, ageH);
                ps.setInt(10, slots);

                ps.setDouble(11, fitScore);    // fit_score
                ps.setString(12, algoVersion); // algo_version
            }

            @Override
            public int getBatchSize() {
                return topIds.size();
            }
        });
    }
}
