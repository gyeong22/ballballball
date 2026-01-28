package com.mandarin.backend.companion.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;

@Getter
@AllArgsConstructor
@Builder
public class CompanionSummary {

    private Long companionId;
    private String title;
}
