package com.mandarin.backend.companion.dto;

import com.mandarin.backend.companion.entity.CompanionCategory;
import com.mandarin.backend.companion.entity.CompanionStatus;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CompanionUpdateRequest {

    private String title;
    private String content;
    private int maxParticipants;
    private CompanionCategory category;
    @Enumerated(EnumType.STRING)
    private CompanionStatus status;

}
