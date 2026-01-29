package com.mandarin.backend.dutchpay.dto.response;

import com.mandarin.backend.dutchpay.entity.DutchpayStatus;
import lombok.*;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DutchpayCancelResponse {

    private Long dutchpayId;
    private DutchpayStatus status; // CANCELED

    private RefundSummary refundSummary;

    @Getter
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class RefundSummary {
        private Integer targetCount;   // DONE 대상 수
        private Integer refundedCount; // 환불 성공 수
        private Integer failedCount;   // 환불 실패(REFUND_REQUESTED) 수
    }
}
