package com.mandarin.backend.dutchpay.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.*;

import java.time.OffsetDateTime;

@Entity
@Table(name = "dutchpay")
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor(access = AccessLevel.PRIVATE)
@Builder
public class Dutchpay extends BaseEntity {

    @Column(name = "companion_id", nullable = false)
    private Long companionId;

    @Column(name = "created_by", nullable = false) // 더치페이를 생성한 회원의 userId
    private Long createdBy;

    @Column(name = "title", nullable = false, length = 100)
    private String title;

    @Column(name = "total_amount", nullable = false)
    private Long totalAmount;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false, length = 20)
    private DutchpayStatus status;

    @Column(name = "expires_at")
    private OffsetDateTime expiresAt;

    public boolean isProceeding() {
        return this.status == DutchpayStatus.PROCEEDING;
    }

    /** 조회 시점 만료 처리용 */
    public boolean isExpiredAt(OffsetDateTime now) {
        return this.expiresAt != null && now.isAfter(this.expiresAt);
    }

    public void markPaid() {
        this.status = DutchpayStatus.PAID;
    }

    public void markCanceled() {
        this.status = DutchpayStatus.CANCELED;
    }

    public void markExpired() {
        this.status = DutchpayStatus.EXPIRED;
    }
}
