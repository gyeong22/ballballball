package com.mandarin.backend.dutchpay.dto.response;

import lombok.*;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DutchpayRefundRetryResponse {

    private Long dutchpayId;

    private RetrySummary retrySummary;

    @Getter
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class RetrySummary {
        private Integer targetCount;   // REFUND_REQUESTED 대상 수
        private Integer refundedCount; // 이번 시도에서 성공
        private Integer failedCount;   // 이번 시도에서 실패(여전히 REFUND_REQUESTED)
    }
}
