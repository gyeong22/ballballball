package com.mandarin.backend.oauth.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class OAuthLoginUrlResponse {
    private String loginUrl;
}
