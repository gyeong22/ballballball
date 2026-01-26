package com.mandarin.backend.oauth.service;

import lombok.Getter;

@Getter
public class OAuthException extends RuntimeException {
    private final String code;

    public OAuthException(String code, String message) {
        super(message);
        this.code = code;
    }
}
