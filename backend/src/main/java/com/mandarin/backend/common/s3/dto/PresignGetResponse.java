package com.mandarin.backend.common.s3.dto;

public record PresignGetResponse(
        String key,
        String viewUrl,
        long expiresInSeconds
) {}
