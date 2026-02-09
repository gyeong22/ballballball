package com.mandarin.backend.dutchpay.service;

import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.entity.ChatRoom;
import com.mandarin.backend.chat.repository.ChatRoomRepository;
import com.mandarin.backend.chat.service.ChatMessageService;
import com.mandarin.backend.dutchpay.client.TossPaymentsClient;
import com.mandarin.backend.dutchpay.dto.request.DutchpayCancelRequest;
import com.mandarin.backend.dutchpay.dto.request.DutchpayCreateRequest;
import com.mandarin.backend.dutchpay.dto.request.DutchpayNotiRequest;
import com.mandarin.backend.dutchpay.dto.request.DutchpayPaymentConfirmRequest;
import com.mandarin.backend.dutchpay.dto.response.*;
import com.mandarin.backend.dutchpay.entity.Dutchpay;
import com.mandarin.backend.dutchpay.entity.DutchpayPayment;
import com.mandarin.backend.dutchpay.entity.DutchpayPaymentStatus;
import com.mandarin.backend.dutchpay.entity.DutchpayStatus;
import com.mandarin.backend.dutchpay.repository.CompanionParticipantRepository;
import com.mandarin.backend.dutchpay.repository.DutchpayPaymentRepository;
import com.mandarin.backend.dutchpay.repository.DutchpayRepository;
import com.mandarin.backend.notification.dto.NotificationEvent;
import com.mandarin.backend.notification.entity.NotificationType;
import com.mandarin.backend.notification.producer.NotificationProducer;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.client.HttpClientErrorException;

import java.time.OffsetDateTime;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;

@Service
@Slf4j
public class DutchpayServiceImpl implements DutchpayService {

    private final DutchpayRepository dutchpayRepository;
    private final DutchpayPaymentRepository paymentRepository;
    private final TossPaymentsClient tossPaymentsClient;
    private final CompanionParticipantRepository companionParticipantRepository;

    private final ChatMessageService chatMessageService;
    private final ChatRoomRepository chatRoomRepository;
    private final NotificationProducer notificationProducer;

    public DutchpayServiceImpl(
            DutchpayRepository dutchpayRepository,
            DutchpayPaymentRepository paymentRepository,
            TossPaymentsClient tossPaymentsClient,
            CompanionParticipantRepository companionParticipantRepository,
            ChatMessageService chatMessageService,
            ChatRoomRepository chatRoomRepository,
            NotificationProducer notificationProducer) {
        this.dutchpayRepository = dutchpayRepository;
        this.paymentRepository = paymentRepository;
        this.tossPaymentsClient = tossPaymentsClient;
        this.companionParticipantRepository = companionParticipantRepository;

        this.chatMessageService = chatMessageService;
        this.chatRoomRepository = chatRoomRepository;
        this.notificationProducer = notificationProducer;
    }
    @Transactional
    @Override
    public DutchpayDetailResponse getDetail(Long dutchpayId, Long userId) {
        // 1. dutchpay 조회 (없으면 404)
        Dutchpay dutchpay = dutchpayRepository.findById(dutchpayId)
                .orElseThrow(() -> new IllegalStateException("존재하지 않는 더치페이입니다."));

        // expiresat 확인하고 만료 처리
        OffsetDateTime now = OffsetDateTime.now();
        if (dutchpay.isProceeding() && dutchpay.getExpiresAt() != null && now.isAfter(dutchpay.getExpiresAt())) {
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
                        .approvedAt(p.getApprovedAt())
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

    @Transactional
    @Override
    public DutchpayCreateResponse create(Long companionId, Long userId, DutchpayCreateRequest request) {

        // validate
        OffsetDateTime now = OffsetDateTime.now();
        if (request.getExpiresAt() != null && request.getExpiresAt().isBefore(now)) {
            throw new IllegalStateException("현재 시각보다 만료 시각이 빠릅니다.");
        }

        // 동행 확인, 참여자 확인
        List<Long> participantUserIds = companionParticipantRepository.findUserIdsByCompanionId(companionId);
        if (participantUserIds.isEmpty()) {
            throw new IllegalStateException("동행이 없거나 참여자가 없습니다. companionId=" + companionId);
        }
        Set<Long> participantSet = new HashSet<>(participantUserIds);

        // 요청자 = 동행 참여자
        if (!participantSet.contains(userId)) {
            throw new IllegalStateException("동행 참여자만 더치페이를 생성할 수 있습니다.");
        }

        // 1) payments 검증: userId 중복 체크 + totalAmount 계산
        long totalAmount = 0L;
        Set<Long> seen = new HashSet<>();

        for (DutchpayCreateRequest.PaymentTarget p : request.getPayments()) {

            // userId 중복 방지
            if (!seen.add(p.getUserId())) {
                throw new IllegalStateException("payments.userId 중복입니다. userId=" + p.getUserId());
            }

            // 결제 대상자 전원 동행 참여자
            if (!participantSet.contains(p.getUserId())) {
                throw new IllegalStateException("동행 참여자가 아닌 유저가 포함되어 있습니다. userId=" + p.getUserId());
            }

            totalAmount += p.getAmount();
        }

        if (totalAmount <= 0) {
            throw new IllegalStateException("총 금액이 0원 이하입니다.");
        }

        // 2) Dutchpay 생성/저장
        Dutchpay dutchpay = Dutchpay.builder()
                .companionId(companionId)
                .createdBy(userId)
                .title(request.getTitle())
                .totalAmount(totalAmount)
                .expiresAt(request.getExpiresAt())
                .status(DutchpayStatus.PROCEEDING)
                .build();

        Dutchpay saved = dutchpayRepository.save(dutchpay);

        // 3) DutchpayPayment N개 생성/저장
        List<DutchpayPayment> payments = request.getPayments().stream()
                .map(p -> DutchpayPayment.builder()
                        .dutchpayId(saved.getId())
                        .userId(p.getUserId())
                        .amount(p.getAmount())
                        .status(DutchpayPaymentStatus.READY)
                        .build())
                .toList();

        paymentRepository.saveAll(payments);

        // 알림 보내기 - 채팅 메시지 + 알림 목록에도 저장
        Long roomId = chatRoomRepository.findByCompanionId(companionId)
                .map(ChatRoom::getId)
                .orElseThrow(() -> new IllegalStateException("동행 채팅방을 찾을 수 없습니다. companionId=" + companionId));
        chatMessageService.save(roomId, userId, "새로운 더치페이가 생성되었습니다. 지금 바로 확인하세요!");

        for (DutchpayCreateRequest.PaymentTarget p : request.getPayments()) {
            if (p.getUserId().equals(userId)) continue; // 생성자 본인 제외
            notificationProducer.send(new NotificationEvent(
                    p.getUserId(),
                    userId,
                    NotificationType.DUTCHPAY,
                    saved.getId(),
                    "새로운 더치페이가 생성되었습니다. 지금 바로 확인하세요!"
            ));
        }

        // 4) Response 만들기
        return DutchpayCreateResponse.builder()
                .dutchpayId(saved.getId())
                .status(saved.getStatus())          // PROCEEDING
                .totalAmount(saved.getTotalAmount())
                .expiresAt(saved.getExpiresAt())
                .createdAt(saved.getCreatedAt())
                .build();
    }

    @Override
    public DutchpayNotiResponse sendNotification(Long dutchpayId, Long userId, DutchpayNotiRequest request) {
        // 더치페이 조회
        Dutchpay dutchpay = dutchpayRepository.findById(dutchpayId)
                .orElseThrow(() -> new IllegalStateException("더치페이를 찾을 수 없습니다."));

        // 더치페이 생성자 확인
        if (!dutchpay.getCreatedBy().equals(userId)) {
            throw new IllegalStateException("알림을 보낼 권한이 없습니다.");
        }

        if (dutchpay.getStatus() != DutchpayStatus.PROCEEDING) {
            throw new IllegalStateException("이미 완료/종료된 더치페이에는 알림을 보낼 수 없습니다.");
        }

        Long companionId = dutchpay.getCompanionId();


        // 알림 보내기 -> 메시지 있으면 그걸로, 없으면 기본: 정산이 완료되지 않은 더치페이가 있습니다. 확인해보세요!
        String content = (request != null && request.getMessage() != null && !request.getMessage().isBlank())
                ? request.getMessage().trim()
                : "정산이 완료되지 않은 더치페이가 있습니다. 확인해보세요!";

        Long roomId = chatRoomRepository.findByCompanionId(companionId)
                .map(ChatRoom::getId)
                .orElseThrow(() -> new IllegalStateException("동행 채팅방을 찾을 수 없습니다. companionId=" + companionId));
        ChatMessage chatMessage = chatMessageService.save(roomId, userId, content);

        // 미결제 참여자들에게 알림 발송
        List<DutchpayPayment> unpaidPayments = paymentRepository.findByDutchpayId(dutchpayId).stream()
                .filter(p -> !p.getStatus().isAlreadyPaid())
                .filter(p -> !p.getUserId().equals(userId))
                .toList();

        for (DutchpayPayment p : unpaidPayments) {
            notificationProducer.send(new NotificationEvent(
                    p.getUserId(),
                    userId,
                    NotificationType.DUTCHPAY,
                    dutchpayId,
                    content
            ));
        }

        // return 만들기
        return DutchpayNotiResponse.builder()
                .companionId(companionId)
                .content(content)
                .sendAt(OffsetDateTime.now())
                .chatMessageId(chatMessage.getId())
                .build();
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
    public DutchpayPaymentPrepareResponse preparePayment(Long dutchpayId, Long userId) {


        // 1. dutchpay 조회
        Dutchpay dutchpay = dutchpayRepository.findById(dutchpayId)
                .orElseThrow(() -> new IllegalStateException("존재하지 않는 더치페이입니다."));


        // validate
        // dutchpay.status == PROCEEDING
        // (expiresAt != null) && now > expiresAt → 409
        OffsetDateTime now = OffsetDateTime.now();
        if (dutchpay.isProceeding() && dutchpay.getExpiresAt() != null && now.isAfter(dutchpay.getExpiresAt())) {
            dutchpay.markExpired();
        }

        if (dutchpay.getStatus() != DutchpayStatus.PROCEEDING) {
            throw new IllegalStateException("진행 중인 더치페이가 아닙니다.");
        }

        // payment.userId == 요청자
        // payment.status.isPayable() == true
        DutchpayPayment payment = (DutchpayPayment) paymentRepository.findByDutchpayIdAndUserId(dutchpayId, userId)
                .orElseThrow(() -> new IllegalStateException("존재하지 않는 더치페이입니다."));

        // 이미 결제 완료면 409
        if (payment.getStatus().isAlreadyPaid()) {
            throw new IllegalStateException("이미 결제 완료된 건입니다.");
        }

        // 환불 요청 등이면 안됨
        if (!payment.getStatus().isPayable()) {
            throw new IllegalStateException("결제 진행이 불가능한 상태입니다.");
        }


        // READY면 기존 orderId 그대로 반환
        if (payment.getStatus() == DutchpayPaymentStatus.READY && payment.getOrderId() != null) {
            return DutchpayPaymentPrepareResponse.builder()
                    .orderId(payment.getOrderId())
                    .amount(payment.getAmount())
                    .build();
        }

        // 2. orderId 생성
        String orderId = generateOrderId(dutchpayId, userId);

        // 3. payment.markReady(orderId)
        payment.makeReady(orderId);

        // 4. save
        paymentRepository.save(payment);

        // 5. response(orderId, amount)
        return DutchpayPaymentPrepareResponse.builder()
                .orderId(orderId)
                .amount(payment.getAmount())
                .build();
    }

    private String generateOrderId(Long dutchpayId, Long userId) {
        return "DP-" + dutchpayId + "-" + userId + "-" + UUID.randomUUID();
    }

    @Transactional
    @Override
    public DutchpayPaymentConfirmResponse confirmPayment(Long dutchpayId, DutchpayPaymentConfirmRequest request, Long userId) {
        // validate
        // orderId로 payment 조회
        DutchpayPayment payment = paymentRepository.findByOrderId(request.getOrderId())
                .orElseThrow(() -> new IllegalStateException("존재하지 않는 더치페이입니다."));

        if (!payment.getDutchpayId().equals(dutchpayId)) {
            throw new IllegalStateException("dutchpayId가 일치하지 않습니다.");
        }
        // payment.userId == 요청자
        if(!payment.getUserId().equals(userId)) {
            throw new IllegalStateException("결제자가 아닙니다.");
        }

        // request.amount == payment.amount
        if(!payment.getAmount().equals(request.getAmount())) {
            throw new IllegalStateException("결제 금액이 일치하지 않습니다.");
        }

        // 5) dutchpay 상태 확인
        Dutchpay dutchpay = dutchpayRepository.findById(dutchpayId)
                .orElseThrow(() -> new IllegalStateException("존재하지 않는 더치페이입니다."));

        OffsetDateTime now = OffsetDateTime.now();
        if (dutchpay.isProceeding() && dutchpay.getExpiresAt() != null && now.isAfter(dutchpay.getExpiresAt())) {
            dutchpay.markExpired();
        }
        if (dutchpay.getStatus() != DutchpayStatus.PROCEEDING) {
            throw new IllegalStateException("진행 중인 더치페이가 아닙니다.");
        }

        // 이미 DONE이면 바로 return(두 번 결제 X)
        if (payment.getStatus().isAlreadyPaid()) {
            return DutchpayPaymentConfirmResponse.builder()
                    .paymentStatus(DutchpayPaymentStatus.DONE)
                    .approvedAt(payment.getApprovedAt())
                    .dutchpayStatus(dutchpay.getStatus())
                    .build();
        }

        try {
            // 1. Toss confirm API 호출
            TossConfirmResponse tossRes = tossPaymentsClient.confirm(
                    request.getPaymentKey(),
                    request.getOrderId(),
                    request.getAmount()
            );

            // 2. api 호출 성공:
            // - payment.markDone(paymentKey)
            // Toss의 status가 DONE일 때만 성공
            if(!"DONE".equals(tossRes.getStatus())) {
                payment.markFailed("NOT_DONE", "toss 결제 결과가 done이 아닙니다. status = " + tossRes.getStatus());

                return DutchpayPaymentConfirmResponse.builder()
                        .paymentStatus(DutchpayPaymentStatus.FAILED) // FAILED
                        .dutchpayStatus(dutchpay.getStatus())        // PROCEEDING
                        .approvedAt(null)
                        .build();
            }

            payment.markDone(tossRes.getPaymentKey(), tossRes.getApprovedAt());


        } catch (HttpClientErrorException e) {
            // 3. 결제 실패:
            // - payment.markFailed(code, message)
            payment.markFailed("TOSS_CONFIRM_FAILED", e.getResponseBodyAsString());

            return DutchpayPaymentConfirmResponse.builder()
                    .paymentStatus(DutchpayPaymentStatus.FAILED)
                    .dutchpayStatus(dutchpay.getStatus())
                    .approvedAt(null)
                    .build();
        } catch (Exception e) {
            payment.markFailed("TOSS_CONFIRM_ERROR", e.getMessage());

            return DutchpayPaymentConfirmResponse.builder()
                    .paymentStatus(DutchpayPaymentStatus.FAILED)
                    .dutchpayStatus(dutchpay.getStatus())
                    .approvedAt(null)
                    .build();
        }


        // 4. save
        // 5. 전원 DONE이면:
        // - dutchpay.markPaid()
        boolean allDone = paymentRepository.findByDutchpayId(dutchpayId).stream()
                .allMatch(p -> p.getStatus().isAlreadyPaid());

        if (allDone) {
            dutchpay.markPaid();
        }

        // 6. response
        return DutchpayPaymentConfirmResponse.builder()
                .paymentStatus(DutchpayPaymentStatus.DONE)
                .dutchpayStatus(dutchpay.getStatus()) // PROCEEDING or PAID
                .approvedAt(payment.getApprovedAt())
                .build();

    }

    @Transactional
    @Override
    public DutchpayCancelResponse cancel(Long dutchpayId, DutchpayCancelRequest request, Long userId) {


        // 각 payment에 대해 개별 환불 처리
        Dutchpay dutchpay = dutchpayRepository.findById(dutchpayId)
                .orElseThrow(() -> new IllegalStateException("존재하지 않는 더치페이입니다."));

        // validate
        // 만료 처리
        OffsetDateTime now = OffsetDateTime.now();
        if (dutchpay.isProceeding()
                && dutchpay.getExpiresAt() != null
                && now.isAfter(dutchpay.getExpiresAt())) {
            dutchpay.markExpired();
        }

        // 1) 요청자 == dutchpay.createdBy
        if (!dutchpay.getCreatedBy().equals(userId)) {
            throw new IllegalStateException("더치페이를 생성한 사람만 취소할 수 있습니다.");
        }

        // 2) dutchpay.status == PROCEEDING
        if (dutchpay.getStatus() != DutchpayStatus.PROCEEDING) {
            throw new IllegalStateException("진행 중인 더치페이만 취소할 수 있습니다.");
        }

        // 1. dutchpay.markCanceled()
        dutchpay.markCanceled();

        // 2. DONE payment들 조회
        List<DutchpayPayment> targetPayments = paymentRepository.findByDutchpayId(dutchpayId).stream()
                .filter(p -> p.getStatus().isAlreadyPaid()) // DONE
                .filter(p -> p.getPaymentKey() != null && !p.getPaymentKey().isBlank())
                .toList();
        // 3. for each payment:
        int targetCount = targetPayments.size();
        int refundedCount = 0;
        int failedCount = 0;

        for (DutchpayPayment p : targetPayments) {
            try {
                // - toss cancel 호출
                tossPaymentsClient.cancel(p.getPaymentKey(), request.getCancelReason());

                // 성공: REFUNDED
                p.markRefunded();
                refundedCount++;

            } catch (HttpClientErrorException e) {
                // 실패: 재시도 대상으로 남김
                p.markRefundRequested("TOSS_CANCEL_FAILED", e.getResponseBodyAsString());
                failedCount++;

            } catch (Exception e) {
                p.markRefundRequested("TOSS_CANCEL_ERROR", e.getMessage());
                failedCount++;
            }
        }
        return DutchpayCancelResponse.builder()
                .dutchpayId(dutchpayId)
                .status(dutchpay.getStatus()) // CANCELED
                .refundSummary(DutchpayCancelResponse.RefundSummary.builder()
                        .targetCount(targetCount)
                        .refundedCount(refundedCount)
                        .failedCount(failedCount)
                        .build())
                .build();
    }

    @Override
    public DutchpayRefundRetryResponse retryRefund(Long dutchpayId) {
        // 대상: payment.status == REFUND_REQUESTED

        // 1. 대상 payment 조회
        Dutchpay dutchpay = dutchpayRepository.findById(dutchpayId)
                .orElseThrow(() -> new IllegalStateException("존재하지 않는 더치페이입니다."));

        List<DutchpayPayment> targetPayments = paymentRepository.findByDutchpayId(dutchpayId).stream()
                .filter(p -> p.getStatus() == DutchpayPaymentStatus.REFUND_REQUESTED)
                .filter(p -> p.getPaymentKey() != null && !p.getPaymentKey().isBlank())
                .toList();

        int targetCount = targetPayments.size();
        int refundedCount = 0;
        int stillFailedCount = 0;

        for (DutchpayPayment p : targetPayments) {
            try {
                // - toss cancel 재호출
                tossPaymentsClient.cancel(p.getPaymentKey(), "환불 재시도");

                // 성공
                p.markRefunded();
                refundedCount++;

            } catch (HttpClientErrorException e) {
                // 실패: 재시도 대상으로 남김
                p.markRefundRequested("TOSS_CANCEL_FAILED", e.getResponseBodyAsString());
                stillFailedCount++;

            } catch (Exception e) {
                p.markRefundRequested("TOSS_CANCEL_ERROR", e.getMessage());
                stillFailedCount++;
            }
        }
        // 3. 결과 집계
        return DutchpayRefundRetryResponse.builder()
                .dutchpayId(dutchpayId)
                .retrySummary(
                        DutchpayRefundRetryResponse.RetrySummary.builder()
                                .targetCount(targetCount)
                                .refundedCount(refundedCount)
                                .failedCount(stillFailedCount)
                                .build()
                )
                .build();

    }
}
