package com.mandarin.backend.common.s3.dto;

public record PresignPutResponse(
        String key,
        String uploadUrl,
        long expiresInSeconds
) {}
