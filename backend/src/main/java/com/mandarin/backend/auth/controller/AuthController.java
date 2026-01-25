package com.mandarin.backend.auth.controller;

import com.mandarin.backend.auth.dto.TokenResponse;
import com.mandarin.backend.auth.service.AuthService;
import com.mandarin.backend.common.response.ApiResponse;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/auth")
public class AuthController {
    private final AuthService authService;
    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @PostMapping
    public ApiResponse<TokenResponse> refresh(){

    }
}
