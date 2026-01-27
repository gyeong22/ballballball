package com.mandarin.backend.companion.entity;


import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "companion_participant")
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

    private LocalDateTime joinedAt;


    public void updateStatus(String status){
        this.status = ParticipantStatus.valueOf(status);
    }

    public static CompanionParticipant create(Long companionId, Long applicationId){
        return new CompanionParticipant(
                null,
                companionId,
                applicationId,
                "MEMBER",
                ParticipantStatus.ACTIVE,
                LocalDateTime.now()
        );
    }

}
