package com.mandarin.backend.dutchpay.dto.response;

import com.mandarin.backend.dutchpay.entity.DutchpayPaymentStatus;
import com.mandarin.backend.dutchpay.entity.DutchpayStatus;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;

import java.time.LocalDateTime;

@Getter
@AllArgsConstructor
@Builder
public class DutchpaySummaryResponse {

    private Long dutchpayId;
    private String title;

    private Long totalAmount;
    private DutchpayStatus status; // 전체 더치페이의 상태

    private LocalDateTime expiresAt;
    private LocalDateTime createdAt;

    private Long amount; // 내가 낼 돈
    private DutchpayPaymentStatus paymentStatus; // 내가 낼 결제의 상태

}