package com.mandarin.backend.dutchpay.service;

import com.mandarin.backend.dutchpay.dto.request.DutchpayCancelRequest;
import com.mandarin.backend.dutchpay.dto.request.DutchpayPaymentConfirmRequest;
import com.mandarin.backend.dutchpay.dto.response.*;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@Slf4j
public class DutchpayServiceImpl implements DutchpayService {
    @Override
    public DutchpayDetailResponse getDetail(Long dutchpayId) {
//        1. dutchpay 조회 (없으면 404)
        // expiresat 확인하고 만료 처리
//        2. payment list 조회
//        3. progress 계산
//        - paidCount
//                - totalCount
//                - paidAmount
//        4. me = payment 중 userId == 나
//        5. DTO 조립
        return null;
    }

    @Override
    public List<DutchpaySummaryItem> getMyDutchpays(Long userId) {
//        1. paymentRepository.findByUserId(userId)
//        2. 각 payment에 대해:
//        - dutchpay 조회
//                - paidCount / totalCount 계산
//                - DutchpaySummaryItem 매핑
//        3. List로 반환
        return List.of();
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
