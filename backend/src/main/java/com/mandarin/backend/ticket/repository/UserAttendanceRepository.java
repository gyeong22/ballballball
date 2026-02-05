package com.mandarin.backend.ticket.repository;

import com.mandarin.backend.ticket.entity.UserAttendance;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface UserAttendanceRepository extends JpaRepository<UserAttendance, Long> {
    boolean existsByVerification_VerificationId(java.util.UUID verificationId);

    @Query("""
        select ua
        from UserAttendance ua
        join fetch ua.verification v
        where ua.userId = :userId
        order by ua.gameAt desc nulls last, ua.createdAt desc
    """)
    List<UserAttendance> findMyTickets(@Param("userId") Long userId);

    @Query("""
        select ua
        from UserAttendance ua
        join fetch ua.verification v
        where ua.userId = :userId
          and ua.id = :attendanceId
    """)
    Optional<UserAttendance> findMyTicketDetail(@Param("userId") Long userId,
                                                @Param("attendanceId") Long attendanceId);

    long countByUserId(Long userId);

}
