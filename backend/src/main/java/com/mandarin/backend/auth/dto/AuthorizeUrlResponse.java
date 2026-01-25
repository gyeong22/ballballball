package com.mandarin.backend.auth.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class AuthorizeUrlResponse {
    // 소셜 로그인 url 넘겨주는 역할
    private String url;
}
