package com.mandarin.backend.dutchpay.dto.response;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import lombok.Getter;

@Getter
@JsonIgnoreProperties(ignoreUnknown = true)
public class TossErrorResponse {
    private String code;
    private String message;
}