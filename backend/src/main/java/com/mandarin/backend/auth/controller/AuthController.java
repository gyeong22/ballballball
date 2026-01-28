package com.mandarin.backend.auth.controller;

import com.mandarin.backend.auth.dto.TokenRefreshRequest;
import com.mandarin.backend.auth.dto.TokenResponse;
import com.mandarin.backend.auth.service.AuthService;
import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.security.principal.UserPrincipal;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/auth")
public class AuthController {
    private final AuthService authService;
    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @PostMapping("/refresh")
    public ApiResponse<TokenResponse> refresh(@RequestBody TokenRefreshRequest request){
        return ApiResponse.success(authService.refresh(request.getRefreshToken()));
    }

    @PostMapping("/logout")
    public ApiResponse<Void> logout(@AuthenticationPrincipal UserPrincipal principal){
    authService.logout(principal.getUserId());
    return ApiResponse.success(null);
    }
}
