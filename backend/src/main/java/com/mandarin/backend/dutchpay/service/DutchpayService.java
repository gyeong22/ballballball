package com.mandarin.backend.dutchpay.service;

import com.mandarin.backend.dutchpay.dto.request.DutchpayCancelRequest;
import com.mandarin.backend.dutchpay.dto.request.DutchpayCreateRequest;
import com.mandarin.backend.dutchpay.dto.request.DutchpayNotiRequest;
import com.mandarin.backend.dutchpay.dto.request.DutchpayPaymentConfirmRequest;
import com.mandarin.backend.dutchpay.dto.response.*;
import jakarta.validation.Valid;

import java.util.List;

public interface DutchpayService {
    DutchpayDetailResponse getDetail(Long dutchpayId, Long userId);

    DutchpayPaymentPrepareResponse preparePayment(Long dutchpayId, Long userId);

    DutchpayPaymentConfirmResponse confirmPayment(Long dutchpayId, DutchpayPaymentConfirmRequest request, Long userId);

    DutchpayCancelResponse cancel(Long dutchpayId, DutchpayCancelRequest request, Long userId);

    DutchpayRefundRetryResponse retryRefund(Long dutchpayId);

    List<DutchpaySummaryItem> getMyDutchpays(Long userId);

    DutchpayCreateResponse create(Long companionId, Long userId, DutchpayCreateRequest request);

    DutchpayNotiResponse sendNotification(Long dutchpayId, Long userId, DutchpayNotiRequest request);
}
