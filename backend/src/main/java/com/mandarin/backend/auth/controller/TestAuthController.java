package com.mandarin.backend.auth.controller;

import com.mandarin.backend.auth.dto.TestLoginRequest;
import com.mandarin.backend.auth.dto.TokenResponse;
import com.mandarin.backend.auth.service.AuthService;
import com.mandarin.backend.common.response.ApiResponse;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/auth")
@ConditionalOnProperty(name = "app.test-login.enabled", havingValue = "true")
public class TestAuthController {
    private final AuthService authService;

    public TestAuthController(AuthService authService) {
        this.authService = authService;
    }

    @PostMapping("/test-login")
    public ApiResponse<TokenResponse> testLogin(@RequestBody(required = false) TestLoginRequest request) {
        String key = request == null ? null : request.getKey();
        return ApiResponse.success(authService.testLogin(key));
    }
}
