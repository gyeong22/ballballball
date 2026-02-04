package com.mandarin.backend.ticket.repository;

import com.mandarin.backend.ticket.entity.TicketVerification;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.UUID;

public interface TicketVerificationRepository extends JpaRepository<TicketVerification, UUID> {
}
