package com.mandarin.backend.ticket.service;

import com.mandarin.backend.ticket.dto.MyTicketResponse;
import com.mandarin.backend.ticket.entity.TicketVerification;
import com.mandarin.backend.ticket.entity.TicketVerificationStatus;
import com.mandarin.backend.ticket.entity.UserAttendance;
import com.mandarin.backend.ticket.repository.TicketVerificationRepository;
import com.mandarin.backend.ticket.repository.UserAttendanceRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Transactional
public class TicketVerificationServiceImpl implements TicketVerificationService {

    private final TicketVerificationRepository verificationRepository;
    private final UserAttendanceRepository attendanceRepository;

    @Override
    public TicketVerification startVerification(UUID verificationId, Long userId, String imageUrl) {
        verificationRepository.findById(verificationId)
                .ifPresent(v -> {
                    throw new IllegalStateException("이미 존재하는 verification_id 입니다.");
                });

        TicketVerification verification = TicketVerification.start(verificationId, userId, imageUrl);
        return verificationRepository.save(verification);
    }

    @Override
    public void completeVerification(UUID verificationId, Long requesterUserId, VerificationResultCommand command) {
        TicketVerification verification = verificationRepository.findById(verificationId)
                .orElseThrow(() -> new IllegalArgumentException("verification not found"));
        validateOwner(verification, requesterUserId);

        validateTransition(verification.getStatus(), command.status());

        switch (command.status()) {
            case APPROVED -> approveAndCreateAttendance(verification, command);
            case REJECTED -> verification.markRejected(command.reasonCode(), command.extractedJson(), command.scoresJson());
            case REVIEW -> verification.markReview(command.reasonCode(), command.extractedJson(), command.scoresJson());
            default -> throw new IllegalArgumentException("허용되지 않은 상태입니다.");
        }
    }

    @Override
    @Transactional(readOnly = true)
    public TicketVerification getVerification(UUID verificationId, Long requesterUserId) {
        TicketVerification verification = verificationRepository.findById(verificationId)
                .orElseThrow(() -> new IllegalArgumentException("verification not found"));
        validateOwner(verification, requesterUserId);
        return verification;
    }

    @Override
    @Transactional(readOnly = true)
    public MyTicketResponse getMyTicket(Long userId) {

        List<UserAttendance> list = attendanceRepository.findMyTickets(userId);

        List<MyTicketResponse.MyTicketItem> tickets = list.stream()
                .map(ua -> MyTicketResponse.MyTicketItem.builder()
                        .attendanceId(ua.getId())
                        .verificationId(ua.getVerification().getVerificationId())
                        .gameAt(ua.getGameAt())
                        .stadium(ua.getStadium())
                        .homeTeam(ua.getHomeTeam())
                        .awayTeam(ua.getAwayTeam())
                        .seat(ua.getSeat())
                        .build())
                .toList();

        return MyTicketResponse.builder()
                .tickets(tickets)
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public MyTicketResponse.MyTicketItem getMyTicketDetail(Long userId, Long attendanceId) {

        UserAttendance ua = attendanceRepository
                .findMyTicketDetail(userId, attendanceId)
                .orElseThrow(() -> new IllegalArgumentException("내 티켓 정보를 찾을 수 없습니다."));

        return MyTicketResponse.MyTicketItem.builder()
                .attendanceId(ua.getId())
                .verificationId(ua.getVerification().getVerificationId())
                .gameAt(ua.getGameAt())
                .stadium(ua.getStadium())
                .homeTeam(ua.getHomeTeam())
                .awayTeam(ua.getAwayTeam())
                .seat(ua.getSeat())
                .build();
    }

    private void approveAndCreateAttendance(TicketVerification verification, VerificationResultCommand command) {
        VerificationResultCommand.AttendanceResult a = command.attendanceResult();
        if (a == null) {
            throw new IllegalArgumentException("APPROVED에는 attendanceResult가 필요합니다.");
        }

        verification.markApproved(command.extractedJson(), command.scoresJson());

        UserAttendance attendance = UserAttendance.of(
                verification.getUserId(),
                verification,
                a.gameAt(),
                a.stadium(),
                a.seat(),
                a.homeTeam(),
                a.awayTeam()
        );

        try {
            attendanceRepository.save(attendance);
        } catch (DataIntegrityViolationException e) {
            throw new IllegalStateException("이미 직관 인증이 생성되었습니다.", e);
        }
    }

    private void validateTransition(TicketVerificationStatus current, TicketVerificationStatus target) {
        if (current == TicketVerificationStatus.APPROVED) {
            throw new IllegalStateException("APPROVED 상태는 변경할 수 없습니다.");
        }
        if (current == TicketVerificationStatus.REJECTED && target == TicketVerificationStatus.APPROVED) {
            throw new IllegalStateException("REJECTED -> APPROVED 전이는 허용되지 않습니다.");
        }
        // Idempotent handling policy can allow current == target.
    }

    private void validateOwner(TicketVerification verification, Long requesterUserId) {
        if (requesterUserId == null || !verification.getUserId().equals(requesterUserId)) {
            throw new AccessDeniedException("forbidden verification access");
        }
    }
}
