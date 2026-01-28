package com.mandarin.backend.dutchpay.service;

import com.mandarin.backend.dutchpay.dto.request.DutchpayCancelRequest;
import com.mandarin.backend.dutchpay.dto.request.DutchpayPaymentConfirmRequest;
import com.mandarin.backend.dutchpay.dto.response.*;
import com.mandarin.backend.dutchpay.entity.Dutchpay;
import com.mandarin.backend.dutchpay.entity.DutchpayPayment;
import com.mandarin.backend.dutchpay.entity.DutchpayPaymentStatus;
import com.mandarin.backend.dutchpay.repository.DutchpayPaymentRepository;
import com.mandarin.backend.dutchpay.repository.DutchpayRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.OffsetDateTime;
import java.util.List;

@Service
@Slf4j
public class DutchpayServiceImpl implements DutchpayService {

    private final DutchpayRepository dutchpayRepository;
    private final DutchpayPaymentRepository paymentRepository;

    public DutchpayServiceImpl(DutchpayRepository dutchpayRepository, DutchpayPaymentRepository paymentRepository) {
        this.dutchpayRepository = dutchpayRepository;
        this.paymentRepository = paymentRepository;
    }
    @Transactional(readOnly = true)
    @Override
    public DutchpayDetailResponse getDetail(Long dutchpayId, Long userId) {
        // 1. dutchpay 조회 (없으면 404)
        Dutchpay dutchpay = dutchpayRepository.findById(dutchpayId)
                .orElseThrow(() -> new IllegalStateException("존재하지 않는 더치페이입니다."));

        // expiresat 확인하고 만료 처리
        OffsetDateTime now = OffsetDateTime.now();
        if (dutchpay.isProceeding() && dutchpay.getExpiresAt() != null && now.isAfter(dutchpay.getExpiresAt())) {
            // readOnly=true라 DB에는 반영 안 됨
            // 추후 환불처리하고 하도록 연결
            dutchpay.markExpired();
        }

        // 2. payment list 조회
        List<DutchpayPayment> payments = paymentRepository.findByDutchpayId(dutchpayId);

        // 3. progress 계산
        // - paidCount
        //         - totalCount
        //         - paidAmount
        int totalCnt = payments.size();
        long paidAmount = payments.stream()
                .filter(p -> p.getStatus() == DutchpayPaymentStatus.DONE)
                .mapToLong(DutchpayPayment::getAmount)
                .sum();

        int paidCnt= (int) payments.stream()
                .filter(p -> p.getStatus() == DutchpayPaymentStatus.DONE)
                .count();

        // 4. me = payment 중 userId == 나
        DutchpayPayment myPayment = payments.stream()
                .filter(p -> p.getUserId().equals(userId))
                .findFirst()
                .orElseThrow(() -> new IllegalStateException("더치페이에 참여하지 않은 사용자입니다. userID = " + userId));

        // 5. DTO 조립
        // - splits
        List<DutchpayDetailResponse.Split> splits = payments.stream()
                .map(p -> DutchpayDetailResponse.Split.builder()
                        .userId(p.getUserId())
                        .amount(p.getAmount())
                        .build())
                .toList();
        // - payments
        List<DutchpayDetailResponse.PaymentStatusItem> paymentStatuses = payments.stream()
                .map(p -> DutchpayDetailResponse.PaymentStatusItem.builder()
                        .userId(p.getUserId())
                        .status(p.getStatus())
                        .build()
                )
                .toList();
        return DutchpayDetailResponse.builder()
                .dutchpayId(dutchpayId)
                .companionId(dutchpay.getCompanionId())
                .createdBy(dutchpay.getCreatedBy())
                .title(dutchpay.getTitle())
                .totalAmount(dutchpay.getTotalAmount())
                .status(dutchpay.getStatus())
                .expiresAt(dutchpay.getExpiresAt())
                .createdAt(dutchpay.getCreatedAt())
                .progress(DutchpayDetailResponse.Progress.builder()
                        .paidCount(paidCnt)
                        .totalCount(totalCnt)
                        .paidAmount(paidAmount)
                        .build())
                .splits(splits)
                .payments(paymentStatuses)
                .me(DutchpayDetailResponse.Me.builder()
                        .amount(myPayment.getAmount())
                        .status(myPayment.getStatus())
                        .build()
                )
                .build();
    }

    @Transactional
    @Override
    public List<DutchpaySummaryItem> getMyDutchpays(Long userId) {
        // 1. paymentRepository.findByUserId(userId)
        List<DutchpayPayment> payments = paymentRepository.findByUserId(userId);

        // 2. 각 payment에 대해:
        // - dutchpay 조회
        // 3. List로 반환
        return payments.stream().map(payment -> toSummaryItem(payment)).toList();
    }

    private DutchpaySummaryItem toSummaryItem(DutchpayPayment payment) {
        // payment에 연결된 dutchpay 조회
        Dutchpay dutchpay = dutchpayRepository.findById(payment.getDutchpayId())
                .orElseThrow(() -> new IllegalStateException(
                        "더치페이가 존재하지 않습니다. id=" + payment.getDutchpayId()
                ));

        // 만료됐으면 만료 처리 -> db에 저장
        if (dutchpay.isProceeding()
                && dutchpay.getExpiresAt() != null
                && OffsetDateTime.now().isAfter(dutchpay.getExpiresAt())) {
            dutchpay.markExpired();
        }

        return DutchpaySummaryItem.builder()
                .dutchpayId(dutchpay.getId())
                .title(dutchpay.getTitle())
                .totalAmount(dutchpay.getTotalAmount())
                .status(dutchpay.getStatus())
                .expiresAt(dutchpay.getExpiresAt())
                .createdAt(dutchpay.getCreatedAt())
                .amount(payment.getAmount())
                .paymentStatus(payment.getStatus())
                .build();
    }

    @Override
    public DutchpayPaymentPrepareResponse preparePayment(Long dutchpayId) {
        // validate
        // 	dutchpay.status == PROCEEDING
        // (expiresAt != null) && now > expiresAt → 409
        // payment.userId == 요청자
        // payment.status.isPayable() == true

//        1. payment 조회
//        2. orderId 생성
//        3. payment.markReady(orderId)
//        4. save
//        5. response(orderId, amount)
        return null;
    }

    @Override
    public DutchpayPaymentConfirmResponse confirmPayment(Long dutchpayId, DutchpayPaymentConfirmRequest request) {
        // validate
        // orderId로 payment 조회
        // payment.userId == 요청자
        // request.amount == payment.amount
        // payment.status != DONE (멱등 처리)

//        1. Toss confirm API 호출
//        2. 성공:
//        - payment.markDone(paymentKey)
//        3. 실패:
//        - payment.markFailed(code, message)
//        4. save
//        5. 전원 DONE이면:
//        - dutchpay.markPaid()
//        6. response

        // Toss의 status가 DONE일 때만 성공
        return null;
    }

    @Override
    public DutchpayCancelResponse cancel(Long dutchpayId, DutchpayCancelRequest request) {
        // 방장만 가능
        // validate
        // 요청자 == dutchpay.createdBy
        // dutchpay.status == PROCEEDING

        // 각 payment에 대해 개별 환불 처리

//        1. dutchpay.markCanceled()
//        2. DONE payment들 조회
//        3. for each payment:
//        try:
//        - toss cancel 호출
//        - payment.markRefunded()
//   catch:
//        - payment.markRefundRequested()
//        4. 결과 집계 후 response
        return null;
    }

    @Override
    public DutchpayRefundRetryResponse retryRefund(Long dutchpayId) {
        // 대상: payment.status == REFUND_REQUESTED

//        1. 대상 payment 조회
//        2. for each:
//        try:
//        - toss cancel 재호출
//        - markRefunded()
//   catch:
//        - 유지
//        3. 결과 집계
        return null;
    }
}
