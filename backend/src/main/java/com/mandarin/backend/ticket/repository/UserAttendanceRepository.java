package com.mandarin.backend.ticket.repository;

import com.mandarin.backend.ticket.entity.UserAttendance;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserAttendanceRepository extends JpaRepository<UserAttendance, Long> {
    boolean existsByVerification_VerificationId(java.util.UUID verificationId);
}
