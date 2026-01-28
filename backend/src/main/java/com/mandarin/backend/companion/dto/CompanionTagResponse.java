package com.mandarin.backend.companion.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class CompanionTagResponse {
    private Long companionId;
    private Long tagId;
    private String name;
}
