package com.mandarin.backend.ticket.entity;

public enum TicketVerificationReasonCode {
    DATE_NOT_FOUND,
    STADIUM_NOT_FOUND,
    TEAM_NOT_FOUND,
    SEAT_NOT_FOUND,

    LOW_CONFIDENCE,
    NOT_TICKET,

    OCR_FAIL
}
