package com.mandarin.backend.dutchpay.dto.response;

import lombok.*;

import java.time.OffsetDateTime;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class TossCancelResponse {
    private String paymentKey;
    private String orderId;
    private String status;      // "CANCELED"
    private OffsetDateTime requestedAt;
}
