package com.mandarin.backend.recommendation.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;

import java.time.OffsetDateTime;
import java.util.UUID;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor
@Builder
@Entity
@Table(
        name = "recommend_impression",
        indexes = {
                @Index(name = "idx_ri_request_user_companion", columnList = "request_id, user_id, companion_id"),
                @Index(name = "idx_ri_created_at", columnList = "created_at"),
                @Index(name = "idx_ri_user_created_at", columnList = "user_id, created_at DESC")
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
    private Integer position;

    @Column(name = "sim_user_meeting_profile", nullable = false)
    private Double simUserMeetingProfile;

    @Column(name = "sim_user_meeting_content", nullable = false)
    private Double simUserMeetingContent;

    @Column(name = "meeting_profile_count", nullable = false)
    private Integer meetingProfileCount;

    @Column(name = "meeting_age_hours", nullable = false)
    private Double meetingAgeHours;

    @Column(name = "remaining_slots", nullable = false)
    private Integer remainingSlots;

    @Column(name = "fit_score")
    private Double fitScore;

    @Column(name = "algo_version", nullable = false)
    private String algoVersion;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private OffsetDateTime createdAt;
}
