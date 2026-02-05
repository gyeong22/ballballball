package com.mandarin.backend.dutchpay.dto.response;

import lombok.*;

import java.time.OffsetDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DutchpayNotiResponse {
    Long companionId;
    Long chatMessageId;
    String content;
    OffsetDateTime sendAt;
}
