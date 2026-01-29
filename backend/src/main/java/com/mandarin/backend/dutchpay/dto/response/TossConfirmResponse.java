package com.mandarin.backend.dutchpay.dto.response;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Getter;

import java.time.OffsetDateTime;

@Getter
@JsonIgnoreProperties(ignoreUnknown = true) // 필요 없는건 무시
public class TossConfirmResponse {

    private String paymentKey;
    private String orderId;
    private String status;          // DONE, IN_PROGRESS ...
    private OffsetDateTime requestedAt;
    private OffsetDateTime approvedAt;
    private String method;          // 카드, 가상계좌 등

    private Failure failure;

    @Getter
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class Failure {
        private String code;
        private String message;
    }
}