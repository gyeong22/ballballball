package com.mandarin.backend.companion.dto;


import com.mandarin.backend.companion.entity.CompanionCategory;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.util.List;

@Getter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CompanionCreateRequest {

    private Long hostUserId;

    private CompanionCategory category;

    private String title;

    private String content;

    private int maxParticipants;

    private String status;

    private List<CompanionTagRequest> tags;

}
