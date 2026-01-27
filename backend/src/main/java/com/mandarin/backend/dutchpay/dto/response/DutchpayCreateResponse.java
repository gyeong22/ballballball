package com.mandarin.backend.dutchpay.dto.response;

import com.mandarin.backend.dutchpay.entity.DutchpayStatus;
import lombok.*;

import java.time.LocalDateTime;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DutchpayCreateResponse {

    private Long dutchpayId;
    private DutchpayStatus status;   // PROCEEDING
    private Long totalAmount;
    private LocalDateTime expiresAt; // nullable
    private LocalDateTime createdAt;
}
