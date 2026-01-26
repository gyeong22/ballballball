package com.mandarin.backend.recommendation.entity;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;

import java.time.OffsetDateTime;
import java.util.UUID;

// name, createdAT
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor
@Builder
@Entity
@Table(
        name = "recommend_impression",
        indexes = {
                @Index(name = "idx_impr_request", columnList = "request_id"),
                @Index(name = "idx_impr_session_created", columnList = "session_id, created_at"),
                @Index(name = "idx_impr_user_created", columnList = "user_id, created_at")
        }
)
public class RecommendImpression {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "impression_id")
    private Long impressionId;

    @Column(name = "request_id", nullable = false)
    private UUID requestId;

    @Column(name = "session_id", nullable = false)
    private UUID sessionId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "companion_id", nullable = false)
    private Long companionId;

    @Column(name = "position", nullable = false)
    private Long position; // ERD가 BIGINT면 Long이 깔끔

    @Column(name = "algo_version")
    private String algoVersion; // TEXT + nullable

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private OffsetDateTime createdAt; // TIMESTAMPTZ에 가장 직관적
}
