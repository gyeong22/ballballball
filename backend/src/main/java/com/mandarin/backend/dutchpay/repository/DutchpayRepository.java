package com.mandarin.backend.dutchpay.repository;

import com.mandarin.backend.dutchpay.entity.Dutchpay;
import com.mandarin.backend.dutchpay.entity.DutchpayPayment;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface DutchpayRepository extends JpaRepository<Dutchpay, Long> {
    List<Dutchpay> findByIdAndCreatedBy(Long id, Long createdBy);
}
