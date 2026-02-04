package com.mandarin.backend.ticket.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(
        name = "user_attendance",
        uniqueConstraints = {
                @UniqueConstraint(name = "uq_user_attendance_verification_id", columnNames = "verification_id")
        },
        indexes = {
                @Index(name = "idx_user_attendance_user_id_created_at", columnList = "user_id, created_at")
        }
)
public class UserAttendance extends BaseEntity {

    @Column(name = "user_id", nullable = false)
    private Long userId;

    /**
     * 검증 1건당 직관결과 1건만 생기도록 UNIQUE + FK
     */
    @OneToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(
            name = "verification_id",
            nullable = false,
            foreignKey = @ForeignKey(name = "fk_user_attendance_verification_id")
    )
    private TicketVerification verification;

    @Column(name = "game_at")
    private OffsetDateTime gameAt;

    @Column(name = "stadium", columnDefinition = "TEXT")
    private String stadium;

    @Column(name = "seat", columnDefinition = "TEXT")
    private String seat;

    @Column(name = "home_team", columnDefinition = "TEXT")
    private String homeTeam;

    @Column(name = "away_team", columnDefinition = "TEXT")
    private String awayTeam;

    public static UserAttendance of(
            Long userId,
            TicketVerification verification,
            OffsetDateTime gameAt,
            String stadium,
            String seat,
            String homeTeam,
            String awayTeam
    ) {
        UserAttendance a = new UserAttendance();
        a.userId = userId;
        a.verification = verification;
        a.gameAt = gameAt;
        a.stadium = stadium;
        a.seat = seat;
        a.homeTeam = homeTeam;
        a.awayTeam = awayTeam;
        return a;
    }
}
