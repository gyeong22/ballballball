package com.mandarin.backend.ticket.service;

import com.mandarin.backend.ticket.dto.MyTicketResponse;
import com.mandarin.backend.ticket.entity.TicketVerification;
import com.mandarin.backend.ticket.entity.TicketVerificationStatus;
import com.mandarin.backend.ticket.entity.UserAttendance;
import com.mandarin.backend.ticket.repository.TicketVerificationRepository;
import com.mandarin.backend.ticket.repository.UserAttendanceRepository;
import com.mandarin.backend.user.repository.TeamRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Slf4j
@Service
@RequiredArgsConstructor
@Transactional
public class TicketVerificationServiceImpl implements TicketVerificationService {

    private final TicketVerificationRepository verificationRepository;
    private final UserAttendanceRepository attendanceRepository;
    private final TeamRepository teamRepository;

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
                        .homeTeam(toTeamName(ua.getHomeTeam()))
                        .awayTeam(toTeamName(ua.getAwayTeam()))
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
                .homeTeam(toTeamName(ua.getHomeTeam()))
                .awayTeam(toTeamName(ua.getAwayTeam()))
                .seat(ua.getSeat())
                .build();
    }

    private void approveAndCreateAttendance(TicketVerification verification, VerificationResultCommand command) {
        VerificationResultCommand.AttendanceResult a = command.attendanceResult();
        if (a == null) {
            throw new IllegalArgumentException("APPROVED에는 attendanceResult가 필요합니다.");
        }

        // 1) 먼저 verification 승인 마킹(기존과 동일)
        verification.markApproved(command.extractedJson(), command.scoresJson());

        // 2) (선택) 팀 값 안전 가드: 오염값을 막기 위한 최소 방어
        //    - UNKNOWN_TEAM / NONE 같은 값은 저장하지 않고 null로 내림
        //    - 정책이 "UNKNOWN_TEAM을 그대로 저장"이면 이 블록은 제거해도 됨
        String home = sanitizeTeam(a.homeTeam());
        String away = sanitizeTeam(a.awayTeam());

        // 3) 저장 직전 값 로그: "언제 LOTTE/NONE이 들어오는지" 확정 진단용
        log.info(
                "[ATTENDANCE-BEFORE-SAVE] verificationId={}, userId={}, gameAt={}, stadium={}, seat={}, homeTeam={}, awayTeam={}, teamsEvidence={}",
                verification.getVerificationId(),
                verification.getUserId(),
                a.gameAt(),
                a.stadium(),
                a.seat(),
                home,
                away,
                command.extractedJson() != null ? command.extractedJson().get("teamsEvidence") : null
        );

        String resolvedStadium = resolveStadium(a.stadium(), home);

        UserAttendance attendance = UserAttendance.of(
                verification.getUserId(),
                verification,
                a.gameAt(),
                resolvedStadium,
                a.seat(),
                home,
                away
        );

        try {
            attendanceRepository.save(attendance);

            // 4) DB 반영 강제 후 재조회: DB 트리거/디폴트로 값이 바뀌는지 확인
            attendanceRepository.flush();
            UserAttendance reloaded = attendanceRepository.findById(attendance.getId())
                    .orElseThrow(() -> new IllegalStateException("saved attendance not found"));

            log.info(
                    "[ATTENDANCE-AFTER-RELOAD] attendanceId={}, verificationId={}, homeTeam={}, awayTeam={}",
                    reloaded.getId(),
                    verification.getVerificationId(),
                    reloaded.getHomeTeam(),
                    reloaded.getAwayTeam()
            );

        } catch (DataIntegrityViolationException e) {
            throw new IllegalStateException("이미 직관 인증이 생성되었습니다.", e);
        }
    }

    /**
     * 팀 문자열 정리:
     * - null/blank -> null
     * - NONE/UNKNOWN_TEAM 같은 sentinel -> null (정책에 따라 수정)
     */
    private static String sanitizeTeam(String team) {
        if (team == null) return null;
        String t = team.trim();
        if (t.isEmpty()) return null;

        // 프로젝트에서 쓰는 sentinel이 있으면 여기서 통일
        if ("NONE".equalsIgnoreCase(t)) return null;
        if ("UNKNOWN_TEAM".equalsIgnoreCase(t)) return null;

        return t;
    }

    private String resolveStadium(String stadiumFromOcr, String homeTeamCode) {
        if (stadiumFromOcr != null && !stadiumFromOcr.isBlank()
                && !"UNKNOWN_STADIUM".equalsIgnoreCase(stadiumFromOcr)) {
            return stadiumFromOcr;
        }
        if (homeTeamCode == null || homeTeamCode.isBlank()) return stadiumFromOcr;
        return teamRepository.findByCode(homeTeamCode)
                .map(team -> team.getHomeStadium())
                .map(stadium -> stadium.getName())
                .orElse(stadiumFromOcr);
    }

    private String toTeamName(String teamCode) {
        if (teamCode == null || teamCode.isBlank()) return null;
        return teamRepository.findByCode(teamCode)
                .map(t -> t.getName())
                .orElse(teamCode);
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
