package com.mandarin.backend.auth.service;

import com.mandarin.backend.auth.dto.TokenResponse;

public interface AuthService {
    TokenResponse refresh(String refreshToken);

    void logout(Long userId);

    TokenResponse testLogin(String key);
}
