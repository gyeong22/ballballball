package com.mandarin.backend.dutchpay.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.*;

import java.time.OffsetDateTime;

@Entity
@Table(
        name = "dutchpay_payment",
        uniqueConstraints = {
                @UniqueConstraint(name = "uk_dutchpay_user", columnNames = {"dutchpay_id", "user_id"}),
                @UniqueConstraint(name = "uk_order_id", columnNames = {"order_id"}),
                @UniqueConstraint(name = "uk_payment_key", columnNames = {"payment_key"})
        }
)
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor(access = AccessLevel.PRIVATE)
@Builder
public class DutchpayPayment extends BaseEntity {

    @Column(name = "dutchpay_id", nullable = false)
    private Long dutchpayId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "amount", nullable = false)
    private Long amount;

    /** prepare에서 생성/갱신 */
    @Column(name = "order_id", length = 64)
    private String orderId;

    /** confirm 성공 시 저장 */
    @Column(name = "payment_key", length = 100)
    private String paymentKey;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false, length = 20)
    private DutchpayPaymentStatus status;

    @Column(name = "fail_code", length = 50)
    private String failCode;

    @Column(name = "fail_message", length = 255)
    private String failMessage;

    @Column(name = "approved_at")
    private OffsetDateTime approvedAt;

    /* ===== 상태 전이 메서드 ===== */

    /** prepare: orderId 발급 + 결제 시도 시작 */
    public void markReady(String newOrderId) {
        this.orderId = newOrderId;
        this.status = DutchpayPaymentStatus.READY;
        this.failCode = null;
        this.failMessage = null;
    }

    /** confirm 성공 */
    public void markDone(String paymentKey, OffsetDateTime approvedAt) {
        this.paymentKey = paymentKey;
        this.approvedAt = approvedAt;
        this.status = DutchpayPaymentStatus.DONE;
        this.failCode = null;
        this.failMessage = null;
    }


    /** confirm 실패 */
    public void markFailed(String code, String message) {
        this.status = DutchpayPaymentStatus.FAILED;
        this.failCode = code;
        this.failMessage = message;
    }

    /** 승인 전 사용자 취소/만료(선택적으로 사용) */
    public void markCanceled() {
        this.status = DutchpayPaymentStatus.CANCELED;
    }

    /** 방장 취소 시 환불 실패 → 재시도 대상으로 남김 */
    public void markRefundRequested(String code, String message) {
        this.status = DutchpayPaymentStatus.REFUND_REQUESTED;
        this.failCode = code;
        this.failMessage = message;
    }

    /** 환불 완료 */
    public void markRefunded() {
        this.status = DutchpayPaymentStatus.REFUNDED;
        this.failCode = null;
        this.failMessage = null;
    }

    public void makeReady(String orderId) {
        this.orderId = orderId;
        this.status = DutchpayPaymentStatus.READY;
    }
}
