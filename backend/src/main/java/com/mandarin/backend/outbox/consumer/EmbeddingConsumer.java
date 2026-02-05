package com.mandarin.backend.outbox.consumer;

import com.mandarin.backend.common.ai.embedding.dto.EmbeddingResult;
import com.mandarin.backend.common.ai.embedding.service.EmbeddingService;
import com.mandarin.backend.companion.embedding.entity.CompanionContentEmbedding;
import com.mandarin.backend.companion.embedding.repository.CompanionEmbeddingJdbcRepository;
import com.mandarin.backend.companion.embedding.repository.ContentEmbRepository;
import com.mandarin.backend.outbox.dto.OutboxMessage;
import com.mandarin.backend.recommendation.repository.PostEmbeddingJdbcRepository;
import com.mandarin.backend.recommendation.repository.UserEmbeddingJdbcRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.security.NoSuchAlgorithmException;
import java.time.OffsetDateTime;

@Slf4j
@Component
@RequiredArgsConstructor
public class EmbeddingConsumer {

    private final EmbeddingService embeddingService;
    private final PostEmbeddingJdbcRepository postEmbeddingJdbcRepository;
    private final UserEmbeddingJdbcRepository userEmbeddingJdbcRepository;
    private final CompanionEmbeddingJdbcRepository companionEmbeddingJdbcRepository;
    private final ContentEmbRepository contentEmbRepository;

    @KafkaListener(topics = "embedding-topic", groupId = "embedding-group")
    @Transactional
    public void consume(OutboxMessage message) {
        if (message == null || message.getPayload() == null) {
            log.warn("임베딩할 내용이 존재하지 않습니다.");
            return;
        }

        String type = message.getPayload().path("type").asText(null);
        long targetId = message.getPayload().path("targetId").asLong(0);
        String text = message.getPayload().path("text").asText(null);

        if (type == null || targetId <= 0 || text == null || text.isBlank()) {
            log.warn("임베딩할 분야가 존재하지 않습니다. type={}, targetId={}", type, targetId);
            return;
        }

        EmbeddingResult result = null;
        try {
            result = embeddingService.embed(text);
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }

        switch (type) {
            case "POST" -> handlePost(targetId, result);
            case "USER" -> handleUser(targetId, result);
            case "COMPANION_CONTENT" -> handleCompanionContent(targetId, result);
            default -> log.warn("unknown embedding type: {}", type);
        }
    }

    private void handlePost(long postId, EmbeddingResult result) {
        postEmbeddingJdbcRepository.upsertEmbedding(postId, result.embedding(), result.contentHash());
    }

    private void handleUser(long userId, EmbeddingResult result) {
        userEmbeddingJdbcRepository.upsertEmbedding(userId, result.embedding());
    }

    private void handleCompanionContent(long companionId, EmbeddingResult result) {
        companionEmbeddingJdbcRepository.updateContentEmbedding(companionId, result.embedding());

        CompanionContentEmbedding emb = contentEmbRepository.findByCompanionId(companionId)
                .orElseGet(() -> CompanionContentEmbedding.builder()
                        .companionId(companionId)
                        .embeddingModel(result.embeddingModel())
                        .createdAt(OffsetDateTime.now())
                        .updatedAt(OffsetDateTime.now())
                        .contentHash(result.contentHash())
                        .build());

        emb.updateContent(result);
        contentEmbRepository.save(emb);
    }
}
