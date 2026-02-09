package com.mandarin.backend.user.dto;

import jakarta.validation.constraints.NotBlank;

public record ProfileImageUpdateRequest(
        @NotBlank String key
) {}
