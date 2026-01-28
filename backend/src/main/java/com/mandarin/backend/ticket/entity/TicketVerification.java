package com.mandarin.backend.ticket.entity;

import jakarta.persistence.*;
import lombok.AccessLevel;

import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
@Table(name = "ticket_verification")
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class TicketVerification {

    @Id
    @GeneratedValue
    @Column(name = "verification_id", columnDefinition = "uuid")
    private UUID verificationId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private Status status = Status.PROCESSING;

    @Column(name = "image_url", nullable = false, columnDefinition = "text")
    private String imageUrl;

    @Column(name = "extracted_json", columnDefinition = "jsonb")
    private String extractedJson; // MVP: String으로 두고, 나중에 JsonNode로 바꿔도 됨

    @Column(name = "game_at")
    private OffsetDateTime gameAt;

    @Column(columnDefinition = "text")
    private String stadium;

    @Column(name = "home_team", columnDefinition = "text")
    private String homeTeam;

    @Column(name = "away_team", columnDefinition = "text")
    private String awayTeam;

    @Column(columnDefinition = "text")
    private String seat;

    private Float confidence;

    @Column(name = "reason_code", length = 50)
    private String reasonCode;

    @Column(name = "created_at", nullable = false)
    private OffsetDateTime createdAt = OffsetDateTime.now();

    @Column(name = "updated_at", nullable = false)
    private OffsetDateTime updatedAt = OffsetDateTime.now();

    @Column(name = "verified_at")
    private OffsetDateTime verifiedAt;

    public enum Status { PROCESSING, VERIFIED, REJECTED, FAILED }

    public static TicketVerification create(Long userId, String imageUrl) {
        TicketVerification v = new TicketVerification();
        v.userId = userId;
        v.imageUrl = imageUrl;
        v.status = Status.PROCESSING;
        v.createdAt = OffsetDateTime.now();
        v.updatedAt = OffsetDateTime.now();
        return v;
    }

    // 상태 변경 메서드
    public void markVerified(String extractedJson, Float confidence,
                             OffsetDateTime gameAt, String stadium, String homeTeam, String awayTeam, String seat) {
        this.status = Status.VERIFIED;
        this.extractedJson = extractedJson;
        this.confidence = confidence;
        this.gameAt = gameAt;
        this.stadium = stadium;
        this.homeTeam = homeTeam;
        this.awayTeam = awayTeam;
        this.seat = seat;
        this.verifiedAt = OffsetDateTime.now();
        this.updatedAt = OffsetDateTime.now();
    }


    // Entity단에서 시간 세팅
    @PrePersist
    void prePersist() {
        this.createdAt = OffsetDateTime.now();
        this.updatedAt = this.createdAt;
    }

    @PreUpdate
    void preUpdate() {
        this.updatedAt = OffsetDateTime.now();
    }

}
