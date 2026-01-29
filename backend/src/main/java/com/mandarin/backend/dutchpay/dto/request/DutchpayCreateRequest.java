package com.mandarin.backend.dutchpay.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.*;

import java.time.OffsetDateTime;
import java.util.List;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DutchpayCreateRequest {

    @NotBlank
    private String title;

    // 미입력 시 만료 없음
    private OffsetDateTime expiresAt;

    @NotEmpty
    private List<PaymentTarget> payments;

    @Getter
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class PaymentTarget {
        @NotNull
        private Long userId;

        @NotNull
        @Positive
        private Long amount;
    }
}
