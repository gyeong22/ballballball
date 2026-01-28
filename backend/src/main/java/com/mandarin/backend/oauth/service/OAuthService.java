package com.mandarin.backend.oauth.service;

import com.mandarin.backend.auth.dto.TokenResponse;

public interface OAuthService {
    String createNaverLoginUrl();
    TokenResponse loginWithNaver(String code, String state);
}
