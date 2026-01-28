package com.mandarin.backend.companion.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;

import java.time.OffsetDateTime;

@Getter
@AllArgsConstructor
@Builder
public class ApplicationDetailResponse {

    private Long applicationId;
    private OffsetDateTime createdAt;
    private String message;
    private CompanionSummary companion;
    private UserSummaryResponse applicantUser;

    public ApplicationDetailResponse(
            Long applicationId,
            OffsetDateTime createdAt,
            String message,

            Long companionId,
            String companionTitle,

            Long userId,
            String nickname,
            String ageRange,
            String gender,
            String profileImage
    ) {
        this.applicationId = applicationId;
        this.createdAt = createdAt;
        this.message = message;

        this.companion = new CompanionSummary(companionId, companionTitle);
        this.applicantUser = new UserSummaryResponse(
                userId,
                nickname,
                ageRange,
                gender,
                profileImage
        );
    }


}
