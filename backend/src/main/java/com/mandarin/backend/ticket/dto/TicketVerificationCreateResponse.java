package com.mandarin.backend.ticket.dto;

import com.mandarin.backend.ticket.entity.TicketVerificationStatus;

import java.util.UUID;

public record TicketVerificationCreateResponse(
        UUID verificationId,
        TicketVerificationStatus status
) {}
