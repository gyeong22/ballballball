package com.mandarin.backend.companion.entity;


import com.mandarin.backend.companion.dto.ApplicationCreateRequest;
import jakarta.persistence.*;
import lombok.*;

import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
@Table(name = "companion_application")
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Getter
@Builder
public class CompanionApplication {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long companionApplicationId;

    private Long applicantId; // 신청자 id

    private Long companionId; // 동행 id

    private String message;

    private OffsetDateTime createdAt;

    @Enumerated(EnumType.STRING)
    private ApplicationStatus status;

    private String appliedSource;

    private UUID appliedRequestId;

    public static CompanionApplication create(ApplicationCreateRequest request, Long companionId, Long userId){
        return CompanionApplication.builder()
                .companionId(companionId)
                .applicantId(userId)
                .message(request.getMessage())
                .createdAt(OffsetDateTime.now())
                .status(ApplicationStatus.REQUESTED)
                .appliedSource(request.getAppliedSource())
                .appliedRequestId(request.getAppliedRequestId())
                .build();
    }

    public void updateStatus(ApplicationStatus status){
        this.status = status;
    }

    public void reject() {
        this.status = ApplicationStatus.REJECTED;
    }

}
