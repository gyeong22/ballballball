package com.mandarin.backend.ticket.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;

import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;

@Getter
@AllArgsConstructor
@Builder
public class MyTicketResponse {
    private final List<MyTicketItem> tickets;

    @Getter
    @AllArgsConstructor
    @Builder
    public static class MyTicketItem {
        private final Long attendanceId;     // user_attendance PK
        private final UUID verificationId;   // ticket_verification PK (UUID)
        private final OffsetDateTime gameAt;
        private final String stadium;
        private final String homeTeam;
        private final String awayTeam;
        private final String seat;
    }
}
