package com.mandarin.backend.dutchpay.dto.request;

import jakarta.validation.constraints.NotBlank;
import lombok.*;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DutchpayCancelRequest {

    @NotBlank
    private String cancelReason;
}
