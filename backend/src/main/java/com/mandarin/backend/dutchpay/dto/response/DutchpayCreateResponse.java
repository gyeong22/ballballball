package com.mandarin.backend.dutchpay.dto.response;

import com.mandarin.backend.dutchpay.entity.DutchpayStatus;
import lombok.*;

import java.time.OffsetDateTime;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DutchpayCreateResponse {

    private Long dutchpayId;
    private DutchpayStatus status;   // PROCEEDING
    private Long totalAmount;
    private OffsetDateTime expiresAt; // nullable
    private OffsetDateTime createdAt;
}
