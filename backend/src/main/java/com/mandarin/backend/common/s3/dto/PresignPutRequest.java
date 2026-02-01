package com.mandarin.backend.common.s3.dto;

import jakarta.validation.constraints.NotBlank;

public record PresignPutRequest(
        @NotBlank String contentType,  // "image/jpeg", "image/png"
        @NotBlank String folder         // "profile", "post", "chat"
) {}
