package com.mandarin.backend.outbox.repository;

import com.mandarin.backend.outbox.entity.EventOutbox;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.time.OffsetDateTime;
import java.util.List;

@Repository
@RequiredArgsConstructor
public class EventOutboxJdbcRepository {

    private final JdbcTemplate jdbcTemplate;

    public List<EventOutbox> lockUnpublishedBatch(int limit) {
        return jdbcTemplate.query(
                """
                SELECT id, aggregate_type, aggregate_id, event_type, payload, created_at, published
                FROM event_outbox
                WHERE published = false
                ORDER BY created_at
                FOR UPDATE SKIP LOCKED
                LIMIT ?
                """,
                (rs, rowNum) -> EventOutbox.builder()
                        .id(rs.getLong("id"))
                        .aggregateType(rs.getString("aggregate_type"))
                        .aggregateId(rs.getLong("aggregate_id"))
                        .eventType(rs.getString("event_type"))
                        .payload(rs.getString("payload"))
                        .createdAt(rs.getObject("created_at", OffsetDateTime.class))
                        .published(rs.getBoolean("published"))
                        .build(),
                limit
        );
    }

    public int markPublished(Long id) {
        return jdbcTemplate.update(
                """
                UPDATE event_outbox
                SET published = true
                WHERE id = ?
                """,
                id
        );
    }
}
