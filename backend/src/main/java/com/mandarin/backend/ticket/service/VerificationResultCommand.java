package com.mandarin.backend.ticket.service;

import com.mandarin.backend.ticket.entity.TicketVerificationStatus;

import java.time.OffsetDateTime;
import java.util.Map;

public record VerificationResultCommand(
        TicketVerificationStatus status,
        Map<String, Object> extractedJson,
        Map<String, Object> scoresJson,
        String reasonCode,
        AttendanceResult attendanceResult
) {
    public record AttendanceResult(
            OffsetDateTime gameAt,
            String stadium,
            String seat,
            String homeTeam,
            String awayTeam
    ) {}

    // 승인용
    public static VerificationResultCommand approved(
            Map<String, Object> extractedJson,
            Map<String, Object> scoresJson,
            AttendanceResult attendanceResult
    ) {
        if (attendanceResult == null) {
            throw new IllegalArgumentException("APPROVED requires attendanceResult");
        }
        return new VerificationResultCommand(
                TicketVerificationStatus.APPROVED,
                extractedJson,
                scoresJson,
                null,
                attendanceResult
        );
    }

    // 거절용
    public static VerificationResultCommand rejected(
            String reasonCode,
            Map<String, Object> extractedJson,
            Map<String, Object> scoresJson
    ) {
        return new VerificationResultCommand(
                TicketVerificationStatus.REJECTED,
                extractedJson,
                scoresJson,
                reasonCode,
                null
        );
    }

    // 리뷰용
    public static VerificationResultCommand review(
            String reasonCode,
            Map<String, Object> extractedJson,
            Map<String, Object> scoresJson
    ) {
        return new VerificationResultCommand(
                TicketVerificationStatus.REVIEW,
                extractedJson,
                scoresJson,
                reasonCode,
                null
        );
    }
}
