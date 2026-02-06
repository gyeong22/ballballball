package com.mandarin.backend.outbox;

import com.mandarin.backend.common.ai.embedding.dto.EmbeddingResult;
import com.mandarin.backend.common.ai.embedding.service.EmbeddingService;
import com.mandarin.backend.outbox.scheduler.EventOutboxPublisher;
import com.mandarin.backend.outbox.service.EventOutboxService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Primary;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.TestPropertySource;

import java.security.NoSuchAlgorithmException;
import java.time.Duration;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertTrue;

@SpringBootTest
@ActiveProfiles("dev")
class EmbeddingOutboxIntegrationTest {

    @Autowired
    private EventOutboxService eventOutboxService;

    @Autowired
    private EventOutboxPublisher eventOutboxPublisher;

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Test
    void outbox_to_consumer_post_user_companion() throws Exception {
        long baseId = System.currentTimeMillis();
        long postId = baseId + 1;
        long userId = baseId + 2;
        long companionId = baseId + 3;

        var postPayload = eventOutboxService.newPayload()
                .put("type", "POST")
                .put("targetId", postId)
                .put("text", "[COMMUNITY_POST]\n제목: t\n본문: c");
        var userPayload = eventOutboxService.newPayload()
                .put("type", "USER")
                .put("targetId", userId)
                .put("text", "user embedding text");
        var companionPayload = eventOutboxService.newPayload()
                .put("type", "COMPANION_CONTENT")
                .put("targetId", companionId)
                .put("text", "[MEETING_PROFILE]\n모임 제목: t\n소개: c");

        eventOutboxService.enqueue("POST", postId, "EMBEDDING_REQUESTED", postPayload);
        eventOutboxService.enqueue("USER", userId, "EMBEDDING_REQUESTED", userPayload);
        eventOutboxService.enqueue("COMPANION", companionId, "EMBEDDING_REQUESTED", companionPayload);

        eventOutboxPublisher.publishLoop();

        waitUntil(() -> exists("post_embedding", "post_id", postId), Duration.ofSeconds(20));
        waitUntil(() -> exists("user_embedding", "user_id", userId), Duration.ofSeconds(20));
        waitUntil(() -> exists("companion_content_embedding", "companion_id", companionId), Duration.ofSeconds(20));

        assertTrue(exists("post_embedding", "post_id", postId));
        assertTrue(exists("user_embedding", "user_id", userId));
        assertTrue(exists("companion_content_embedding", "companion_id", companionId));
    }

    private boolean exists(String table, String idColumn, long id) {
        Integer count = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM " + table + " WHERE " + idColumn + " = ?",
                Integer.class,
                id
        );
        return count != null && count > 0;
    }

    private void waitUntil(Check check, Duration timeout) throws InterruptedException {
        long end = System.currentTimeMillis() + timeout.toMillis();
        while (System.currentTimeMillis() < end) {
            if (check.ok()) return;
            Thread.sleep(200);
        }
        assertTrue(check.ok(), "condition not met within " + timeout);
    }

    @FunctionalInterface
    interface Check {
        boolean ok();
    }
}
