package com.mandarin.backend.ticket.entity;


import jakarta.persistence.*;
import lombok.*;

import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
@Table(name = "user_attendance",
        uniqueConstraints = @UniqueConstraint(name = "uq_attendance_verification", columnNames = "verification_id"))
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class UserAttendance {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "attendance_id")
    private Long attendanceId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "verification_id", nullable = false, columnDefinition = "uuid")
    private UUID verificationId;

    @Column(name = "game_at")
    private OffsetDateTime gameAt;

    @Column(columnDefinition = "text")
    private String stadium;

    @Column(columnDefinition = "text")
    private String seat;

    @Column(name = "home_team", columnDefinition = "text")
    private String homeTeam;

    @Column(name = "away_team", columnDefinition = "text")
    private String awayTeam;

    @Column(name = "created_at", nullable = false)
    private OffsetDateTime createdAt = OffsetDateTime.now();

    public static UserAttendance fromVerification(Long userId, TicketVerification v) {
        UserAttendance a = new UserAttendance();
        a.userId = userId;
        a.verificationId = v.getVerificationId();
        a.gameAt = v.getGameAt();
        a.stadium = v.getStadium();
        a.seat = v.getSeat();
        a.homeTeam = v.getHomeTeam();
        a.awayTeam = v.getAwayTeam();
        a.createdAt = OffsetDateTime.now();
        return a;
    }
}

