package com.mandarin.backend.ticket.repository;

import com.mandarin.backend.ticket.entity.TicketVerification;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface TicketVerificationRepository extends JpaRepository<TicketVerification, UUID> {

    // user_id로 최근 10개 조회 (인덱스랑도 맞음)
    List<TicketVerification> findTop10ByUserIdOrderByCreatedAtDesc(Long userId);
}
