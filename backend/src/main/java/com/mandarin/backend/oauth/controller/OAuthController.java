package com.mandarin.backend.oauth.controller;

import com.mandarin.backend.auth.dto.TokenResponse;
import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.oauth.dto.OAuthLoginUrlResponse;
import com.mandarin.backend.oauth.service.OAuthService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/oauth/naver")
public class OAuthController {
    private final OAuthService oAuthService;
    public OAuthController(OAuthService oAuthService) {
        this.oAuthService = oAuthService;
    }

    @GetMapping("/login-url")
    public ApiResponse<OAuthLoginUrlResponse> getLoginUrl() {
        String url = oAuthService.createNaverLoginUrl();
        return ApiResponse.success(new OAuthLoginUrlResponse(url));
    }

    @GetMapping("/callback")
    public ApiResponse<TokenResponse> callback(@RequestParam String code, @RequestParam String state){
        TokenResponse tokenResponse = oAuthService.loginWithNaver(code, state);
        return ApiResponse.success("네이버 로그인 성공", tokenResponse);
    }
}
