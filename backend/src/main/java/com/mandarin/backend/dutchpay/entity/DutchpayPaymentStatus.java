package com.mandarin.backend.dutchpay.entity;

public enum DutchpayPaymentStatus {
    READY,            // orderId 발급됨(결제 시도 시작)
    DONE,             // 토스 승인 완료
    FAILED,           // 승인 실패(토스 confirm 실패)
    CANCELED,         // 승인 전 사용자 취소/만료(결제창에서 취소)
    REFUND_REQUESTED, // 환불 요청됨(실패/재시도 대상)
    REFUNDED;          // 환불 완료

    // 이미 결제 완료됨 (재결제/confirm 불가)
    public boolean isAlreadyPaid() {
        return this == DONE;
    }

    // 결제 시도 가능 상태 (prepare 허용)
    public boolean isPayable() {
        return this == READY || this == FAILED || this == CANCELED;
    }

    // 환불까지 완료된 상태
    public boolean isRefundCompleted() {
        return this == REFUNDED;
    }
}