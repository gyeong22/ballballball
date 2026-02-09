package com.mandarin.backend.ticket.service;

import com.mandarin.backend.ticket.dto.MyTicketResponse;
import com.mandarin.backend.ticket.entity.TicketVerification;
import com.mandarin.backend.ticket.service.VerificationResultCommand;

import java.util.UUID;

public interface TicketVerificationService {

    TicketVerification startVerification(
            UUID verificationId,
            Long userId,
            String imageUrl
    );

    void completeVerification(
            UUID verificationId,
            Long requesterUserId,
            VerificationResultCommand command
    );

    TicketVerification getVerification(UUID verificationId, Long requesterUserId);

    MyTicketResponse getMyTicket(Long userId);

    MyTicketResponse.MyTicketItem getMyTicketDetail(Long userId, Long attendanceId);
}
