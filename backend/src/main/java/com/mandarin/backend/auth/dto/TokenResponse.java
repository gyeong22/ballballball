package com.mandarin.backend.auth.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class TokenResponse {
    private String accessToken;
    private String refreshToken;
    private Long userId;
    private String role;
    @JsonProperty("isNewUser")
    private boolean isNewUser;
    @JsonProperty("signupCompleted")
    private boolean signupCompleted;
}
