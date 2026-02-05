package com.mandarin.backend.ticket.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.security.principal.UserPrincipal;
import com.mandarin.backend.ticket.dto.*;
import com.mandarin.backend.ticket.entity.TicketVerification;
import com.mandarin.backend.ticket.service.TicketVerificationService;
import com.mandarin.backend.ticket.service.VerificationResultCommand;
import com.mandarin.backend.ticket.service.VerificationResultCommandMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/api/v1/tickets/verifications")
@RequiredArgsConstructor
public class TicketVerificationController {

    private final TicketVerificationService service;
    private final VerificationResultCommandMapper mapper;

    /**
     * 1) 검증 생성 (PROCESSING)
     */
    @PostMapping
    public TicketVerificationCreateResponse start(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestParam String imageUrl
    ) {
        if (principal == null) {
            throw new AccessDeniedException("authentication required");
        }
        UUID verificationId = UUID.randomUUID();

        TicketVerification v = service.startVerification(
                verificationId,
                principal.getUserId(),
                imageUrl
        );

        return new TicketVerificationCreateResponse(
                v.getVerificationId(),
                v.getStatus()
        );
    }

    /**
     * 2) 결과 제출 (OCR 결과 기반으로 APPROVED/REVIEW/REJECTED 결정)
     * - 프론트가 즉시 UI 분기 가능하도록 결과를 반환한다.
     */
    @PostMapping("/{id}/result")
    public VerificationResultResponse submitResult(
            @PathVariable("id") UUID id,
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody OcrResultDto ocrResult
    ) {
        if (principal == null) {
            throw new AccessDeniedException("authentication required");
        }
        
        // 임시 로그 추가
        System.out.println("[OCR-IN] rawText.len=" + (ocrResult.rawText() == null ? 0 : ocrResult.rawText().length()));
        System.out.println("[OCR-IN] lines.size=" + (ocrResult.lines() == null ? null : ocrResult.lines().size()));
        if (ocrResult.lines() != null) {
            for (int i = 0; i < Math.min(ocrResult.lines().size(), 5); i++) {
                var l = ocrResult.lines().get(i);
                System.out.println("[OCR-IN] line[" + i + "] text=" + (l == null ? null : l.text())
                        + ", conf=" + (l == null ? null : l.confidence())
                        + ", bbox=" + (l == null || l.bbox() == null ? null : (l.bbox().x()+","+l.bbox().y())));
            }
        }//끝
        
        
        VerificationResultCommand command = mapper.from(ocrResult);
        service.completeVerification(id, principal.getUserId(), command);

        TicketVerification v = service.getVerification(id, principal.getUserId());

        return new VerificationResultResponse(
                v.getVerificationId(),
                v.getStatus().name(),
                v.getReasonCode(),
                v.getScoresJson()
        );
    }


    /**
     * 3) 단건 조회 (폴링/재조회용)
     */
    @GetMapping("/{id}")
    public VerificationResultResponse get(
            @PathVariable UUID id,
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        if (principal == null) {
            throw new AccessDeniedException("authentication required");
        }
        TicketVerification v = service.getVerification(id, principal.getUserId());
        return new VerificationResultResponse(
                v.getVerificationId(),
                v.getStatus().name(),
                v.getReasonCode(),
                v.getScoresJson()
        );
    }

    // 유저별 내 티켓 목록 조회
    @GetMapping("/me")
    public ApiResponse<MyTicketResponse> getMyTicket(@AuthenticationPrincipal UserPrincipal principal) {
        System.out.println("[TICKETS] principal userId=" + (principal != null ? principal.getUserId() : "null"));
        return ApiResponse.success(service.getMyTicket(principal.getUserId()));
    }

    // 내 티켓 상세 정보 조회
    @GetMapping("/me/{attendanceId}")
    public ApiResponse<MyTicketResponse.MyTicketItem> getTicketDetail(@AuthenticationPrincipal UserPrincipal principal,
                                                                      @PathVariable Long attendanceId) {
        return ApiResponse.success(service.getMyTicketDetail(principal.getUserId(), attendanceId));
    }

}
