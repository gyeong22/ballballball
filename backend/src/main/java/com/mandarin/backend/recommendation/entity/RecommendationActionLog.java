package com.mandarin.backend.recommendation.entity;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;

import java.time.OffsetDateTime;
import java.util.UUID;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor
@Builder
@Entity
@Table(
        name = "recommendation_action_log",
        indexes = {
                @Index(name = "idx_action_request", columnList = "request_id"),
                @Index(name = "idx_action_session_created", columnList = "session_id, created_at"),
                @Index(name = "idx_action_user_created", columnList = "user_id, created_at")
        }
)
public class RecommendationActionLog {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "action_id")
    private Long actionId;

    @Column(name = "request_id", nullable = false)
    private UUID requestId;

    @Column(name = "session_id", nullable = false)
    private UUID sessionId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "companion_id", nullable = false)
    private Long companionId;

    @Column(name = "action_type", nullable = false)
    private String actionType; // MVP: "CLICK" 고정해도 됨 (ERD default)

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private OffsetDateTime createdAt;
}
