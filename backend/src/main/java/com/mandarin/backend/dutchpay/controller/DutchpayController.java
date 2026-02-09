package com.mandarin.backend.dutchpay.controller;

import com.mandarin.backend.chat.service.ChatMessageService;
import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.dutchpay.dto.request.DutchpayCancelRequest;
import com.mandarin.backend.dutchpay.dto.request.DutchpayNotiRequest;
import com.mandarin.backend.dutchpay.dto.request.DutchpayPaymentConfirmRequest;
import com.mandarin.backend.dutchpay.dto.response.*;
import com.mandarin.backend.dutchpay.service.DutchpayService;
import com.mandarin.backend.security.principal.UserPrincipal;
import jakarta.validation.Valid;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@Slf4j
@RequestMapping("/api/v1/dutchpays")
public class DutchpayController {
    private final DutchpayService dutchpayService;

    DutchpayController(DutchpayService dutchpayService) {
        this.dutchpayService = dutchpayService;
    }

    // 더치페이 생성은 companion에서 처리

    // 더치페이 전체 조회
    @GetMapping
    public ResponseEntity<ApiResponse<List<DutchpaySummaryItem>>> getMyDutchpays(
            @AuthenticationPrincipal UserPrincipal userPrincipal
    ) {
        Long userId = userPrincipal.getUserId();
        List<DutchpaySummaryItem> res = dutchpayService.getMyDutchpays(userId);
        return ResponseEntity.ok(ApiResponse.success(res));
    }

    // 더치페이 상세 조회
    @GetMapping("/{dutchpayId}")
    public ResponseEntity<ApiResponse<DutchpayDetailResponse>> getDetail(
            @PathVariable Long dutchpayId,
            @AuthenticationPrincipal UserPrincipal userPrincipal
    ) {
        Long userId = userPrincipal.getUserId();
        DutchpayDetailResponse res = dutchpayService.getDetail(dutchpayId, userId);
        return ResponseEntity.ok(ApiResponse.success(res));
    }

    // 더치페이 결제 준비(order_id) 발급
    @PostMapping("/{dutchpayId}/payments/prepare")
    public ResponseEntity<ApiResponse<DutchpayPaymentPrepareResponse>> preparePayment(
            @PathVariable Long dutchpayId,
            @AuthenticationPrincipal UserPrincipal userPrincipal
    ) {
        Long userId = userPrincipal.getUserId();
        DutchpayPaymentPrepareResponse res = dutchpayService.preparePayment(dutchpayId, userId);
        return ResponseEntity.ok(ApiResponse.success(res));
    }

    // 결제 승인(POST)
    @PostMapping("/{dutchpayId}/payments/confirm")
    public ResponseEntity<ApiResponse<DutchpayPaymentConfirmResponse>> confirmPayment(
            @PathVariable Long dutchpayId,
            @AuthenticationPrincipal UserPrincipal userPrincipal,
            @Valid @RequestBody DutchpayPaymentConfirmRequest request
    ) {
        Long userId = userPrincipal.getUserId();
        DutchpayPaymentConfirmResponse res = dutchpayService.confirmPayment(dutchpayId, request, userId);
        return ResponseEntity.ok(ApiResponse.success(res));
    }

    // 더치페이 취소
    @PostMapping("/{dutchpayId}/cancel")
    public ResponseEntity<ApiResponse<DutchpayCancelResponse>> cancel(
            @PathVariable Long dutchpayId,
            @AuthenticationPrincipal UserPrincipal userPrincipal,
            @Valid @RequestBody DutchpayCancelRequest request
    ) {
        Long userId = userPrincipal.getUserId();
        DutchpayCancelResponse res = dutchpayService.cancel(dutchpayId, request, userId);
        return ResponseEntity.ok(ApiResponse.success(res));
    }

    // 환불 실패건에 대해 재시도 -> 지금 당장 쓰진 않을지도
    @PostMapping("/{dutchpayId}/refunds/retry")
    public ResponseEntity<ApiResponse<DutchpayRefundRetryResponse>> retryRefund(
            @PathVariable Long dutchpayId
    ) {
        DutchpayRefundRetryResponse res = dutchpayService.retryRefund(dutchpayId);
        return ResponseEntity.ok(ApiResponse.success(res));
    }

    // 알림 보내기
    @PostMapping("/{dutchpayId}/notification")
    public ResponseEntity<ApiResponse<?>> sendNotification(
            @PathVariable Long dutchpayId,
            @AuthenticationPrincipal UserPrincipal userPrincipal,
            @RequestBody DutchpayNotiRequest request
            ) {
        Long userId = userPrincipal.getUserId();
        DutchpayNotiResponse res = dutchpayService.sendNotification(dutchpayId, userId, request);

        return ResponseEntity.ok(ApiResponse.success(res));
    }
}
