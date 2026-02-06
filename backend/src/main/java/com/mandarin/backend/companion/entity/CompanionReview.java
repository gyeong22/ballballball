package com.mandarin.backend.companion.entity;

import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@Entity
@Table(
        name = "companion_review",
        uniqueConstraints = @UniqueConstraint(
                columnNames = {"companion_id", "reviewer_id", "reviewee_id"}
        )
)
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Getter
public class CompanionReview {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long companionReviewId;

    @Column(name = "companion_id", nullable = false)
    private Long companionId;

    @Column(name = "reviewer_id", nullable = false)
    private Long reviewerId;

    @Column(name = "reviewee_id", nullable = false)
    private Long revieweeId;

    @Column(nullable = false)
    private int rating;

    @Column(name = "created_at", nullable = false, updatable = false)
    private OffsetDateTime createdAt;

    public static CompanionReview create(Long companionId, Long reviewerId, Long revieweeId, int rating) {
        return new CompanionReview(null, companionId, reviewerId, revieweeId, rating, OffsetDateTime.now());
    }
}
