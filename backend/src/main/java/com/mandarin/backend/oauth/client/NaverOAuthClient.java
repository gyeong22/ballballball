package com.mandarin.backend.oauth.client;

import com.mandarin.backend.oauth.dto.NaverProfileResponse;
import com.mandarin.backend.oauth.dto.NaverTokenResponse;

public interface NaverOAuthClient {
    NaverTokenResponse exchangeCodeForToken(String code, String state);
    NaverProfileResponse fetchProfile(String accessToken);
}
