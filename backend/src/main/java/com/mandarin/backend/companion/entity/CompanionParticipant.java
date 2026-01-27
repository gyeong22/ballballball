package com.mandarin.backend.companion.entity;


import jakarta.persistence.*;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "companion_participant")
public class CompanionParticipant {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long companionParticipantId;

    private Long companionId;

    @Column(name = "user_id")   //fk
    private Long participantId;

    private String role;

    private String status;

    private LocalDateTime joinedAt;

    private String appliedSource;

    private UUID appliedRequestId;
}
