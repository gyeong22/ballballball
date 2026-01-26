package com.mandarin.backend.companion.dto;

import com.mandarin.backend.companion.entity.CompanionTag;
import lombok.*;

import java.util.List;

@Getter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CompanionViewResponse {

    private Long companionId;
    private String title;
    private String content;
    private List<CompanionTagResponse> tags;
    private int currentParticipants;
    private boolean isParticipate;
    private String profileImg;
    private String userId;
    private String username;
    private String ageGroup;
    private String gender;
    private String status;

}
