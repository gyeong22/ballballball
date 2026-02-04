package com.mandarin.backend.ticket.dto;

import java.util.Map;
import java.util.UUID;

public record VerificationResultResponse(
        UUID verificationId,
        String status,        // PROCESSING / APPROVED / REVIEW / REJECTED
        String reasonCode,    // LOW_CONFIDENCE 등
        Map<String, Object> scoresJson
) {}

