package com.mandarin.backend.ticket.entity;

import com.mandarin.backend.common.entity.BaseTimeEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.LastModifiedDate;

import java.time.OffsetDateTime;
import java.util.Map;
import java.util.UUID;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(
        name = "ticket_verification",
        indexes = {
                @Index(name = "idx_ticket_verification_user_id_created_at", columnList = "user_id, created_at"),
                @Index(name = "idx_ticket_verification_status_created_at", columnList = "status, created_at")
        }
)
public class TicketVerification extends BaseTimeEntity {

    @Id
    @Column(name = "verification_id", nullable = false, updatable = false)
    private UUID verificationId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false, length = 20)
    private TicketVerificationStatus status = TicketVerificationStatus.PROCESSING;

    @Column(name = "image_url", nullable = false, columnDefinition = "TEXT")
    private String imageUrl;

    /**
     * OCR raw output + candidates etc.
     * JSON 구조는 DTO 스키마(OcrResult)에 맞춰서 넣으면 됨.
     */
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "extracted_json", columnDefinition = "jsonb")
    private Map<String, Object> extractedJson;

    /**
     * {"total":0.87,"dateTime":0.92,"stadium":0.85,"teams":0.78,"seat":0.90}
     */
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "scores_json", columnDefinition = "jsonb")
    private Map<String, Object> scoresJson;

    @Column(name = "reason_code", length = 50)
    private String reasonCode;

    @CreatedDate
    @Column(name = "created_at", updatable = false, nullable = false)
    private OffsetDateTime createdAt;

    @LastModifiedDate
    @Column(name = "updated_at")
    private OffsetDateTime updatedAt;

    @Column(name = "verified_at")
    private OffsetDateTime verifiedAt;

    // Factory
    public static TicketVerification start(UUID verificationId, Long userId, String imageUrl) {
        TicketVerification v = new TicketVerification();
        v.verificationId = verificationId;
        v.userId = userId;
        v.imageUrl = imageUrl;
        v.status = TicketVerificationStatus.PROCESSING;
        return v;
    }

    // Domain methods
    public void markApproved(Map<String, Object> extractedJson, Map<String, Object> scoresJson) {
        this.status = TicketVerificationStatus.APPROVED;
        this.extractedJson = extractedJson;
        this.scoresJson = scoresJson;
        this.reasonCode = null;
        this.verifiedAt = OffsetDateTime.now();
    }

    public void markRejected(String reasonCode, Map<String, Object> extractedJson, Map<String, Object> scoresJson) {
        this.status = TicketVerificationStatus.REJECTED;
        this.reasonCode = reasonCode;
        this.extractedJson = extractedJson;
        this.scoresJson = scoresJson;
        this.verifiedAt = OffsetDateTime.now();
    }

    public void markReview(String reasonCode, Map<String, Object> extractedJson, Map<String, Object> scoresJson) {
        this.status = TicketVerificationStatus.REVIEW;
        this.reasonCode = reasonCode;
        this.extractedJson = extractedJson;
        this.scoresJson = scoresJson;
        this.verifiedAt = OffsetDateTime.now();
    }
}
