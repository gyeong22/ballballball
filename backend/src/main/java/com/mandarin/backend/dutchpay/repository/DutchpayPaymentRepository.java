package com.mandarin.backend.dutchpay.repository;

import com.mandarin.backend.dutchpay.entity.DutchpayPayment;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface DutchpayPaymentRepository extends JpaRepository<DutchpayPayment, Long> {
    List<DutchpayPayment> findByUserId(Long userId);

    List<DutchpayPayment> findByDutchpayId(Long dutchpayId);

    DutchpayPayment findByDutchpayIdAndUserId(Long dutchpayId, Long userId);
}
