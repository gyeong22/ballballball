package com.mandarin.backend.companion.dto;

import lombok.*;

@Getter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CompanionTagRequest {
    private Long tagId;
    private String tagName;
}
