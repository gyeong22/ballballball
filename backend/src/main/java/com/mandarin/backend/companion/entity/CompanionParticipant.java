package com.mandarin.backend.companion.entity;


import jakarta.persistence.*;
import lombok.*;

import java.time.OffsetDateTime;


@Entity
@Table(name = "companion_participant",
        uniqueConstraints = @UniqueConstraint(columnNames = {"companion_id", "user_id"})
)
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Getter
@Builder
public class CompanionParticipant {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long companionParticipantId;

    private Long companionId;

    @Column(name = "user_id")   //fk
    private Long participantId;

    private String role;

    @Enumerated(EnumType.STRING)
    private ParticipantStatus status;

    private OffsetDateTime joinedAt;


    public void updateStatus(String status){
        this.status = ParticipantStatus.valueOf(status);
    }

    public static CompanionParticipant create(Long companionId, Long applicationId, String role){
        return new CompanionParticipant(
                null,
                companionId,
                applicationId,
                role,
                ParticipantStatus.ACTIVE,
                OffsetDateTime.now()
        );
    }

}
