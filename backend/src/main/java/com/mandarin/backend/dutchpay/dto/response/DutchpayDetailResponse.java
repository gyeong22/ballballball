package com.mandarin.backend.dutchpay.dto.response;

import com.mandarin.backend.dutchpay.entity.DutchpayPaymentStatus;
import com.mandarin.backend.dutchpay.entity.DutchpayStatus;
import lombok.*;

import java.time.OffsetDateTime;
import java.util.List;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DutchpayDetailResponse {

    private Long dutchpayId;
    private Long companionId;
    private Long createdBy;

    private String title;
    private Long totalAmount;
    private DutchpayStatus status;

    private OffsetDateTime expiresAt;  // nullable
    private OffsetDateTime createdAt;

    private Progress progress;

    private List<Split> splits;
    private List<PaymentStatusItem> payments;

    // 나의 결제 정보
    private Me me;

    @Getter
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class Progress {
        private Integer paidCount;
        private Integer totalCount;
        private Long paidAmount;
    }

    @Getter
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class Split {
        private Long userId;
        private Long amount;
    }

    @Getter
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class PaymentStatusItem {
        private Long userId;
        private DutchpayPaymentStatus status;
        private OffsetDateTime approvedAt;
    }

    @Getter
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class Me {
        private Long amount;
        private DutchpayPaymentStatus status;
    }
}
