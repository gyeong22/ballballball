package com.mandarin.backend.dutchpay.dto.response;

import com.mandarin.backend.dutchpay.entity.DutchpayPaymentStatus;
import com.mandarin.backend.dutchpay.entity.DutchpayStatus;
import lombok.*;

import java.time.OffsetDateTime;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DutchpayPaymentConfirmResponse {

    private DutchpayPaymentStatus paymentStatus; // DONE of FAILED
    private DutchpayStatus dutchpayStatus;       // PROCEEDING or PAID
    private OffsetDateTime approvedAt;
}
