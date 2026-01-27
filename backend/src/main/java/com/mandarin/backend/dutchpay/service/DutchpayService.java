package com.mandarin.backend.dutchpay.service;

import com.mandarin.backend.dutchpay.dto.request.DutchpayCancelRequest;
import com.mandarin.backend.dutchpay.dto.request.DutchpayPaymentConfirmRequest;
import com.mandarin.backend.dutchpay.dto.response.*;
import jakarta.validation.Valid;

import java.util.List;

public interface DutchpayService {
    DutchpayDetailResponse getDetail(Long dutchpayId);

    DutchpayPaymentPrepareResponse preparePayment(Long dutchpayId);

    DutchpayPaymentConfirmResponse confirmPayment(Long dutchpayId, DutchpayPaymentConfirmRequest request);

    DutchpayCancelResponse cancel(Long dutchpayId, DutchpayCancelRequest request);

    DutchpayRefundRetryResponse retryRefund(Long dutchpayId);

    List<DutchpaySummaryItem> getMyDutchpays(Long userId);
}
