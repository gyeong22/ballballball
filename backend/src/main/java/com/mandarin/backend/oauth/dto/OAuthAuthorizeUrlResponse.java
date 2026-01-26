package com.mandarin.backend.oauth.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class OAuthAuthorizeUrlResponse {
    private String provider;     // "NAVER" 등
    private String authorizeUrl;  // 프론트가 열 URL
}
