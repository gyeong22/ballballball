package com.mandarin.backend.dutchpay.dto.response;

import lombok.*;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DutchpayPaymentPrepareResponse {

    private String orderId;
    private Long amount;
}
