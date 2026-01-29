package com.mandarin.backend.dutchpay.repository;

import com.mandarin.backend.dutchpay.entity.DutchpayPayment;
import jakarta.validation.constraints.NotBlank;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface DutchpayPaymentRepository extends JpaRepository<DutchpayPayment, Long> {
    List<DutchpayPayment> findByUserId(Long userId);

    List<DutchpayPayment> findByDutchpayId(Long dutchpayId);

    Optional<DutchpayPayment> findByDutchpayIdAndUserId(Long dutchpayId, Long userId);

    Optional<DutchpayPayment> findByOrderId(@NotBlank String orderId);
}
