package com.mandarin.backend.companion.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.mandarin.backend.companion.entity.CompanionStatus;
import com.mandarin.backend.companion.entity.CompanionTag;
import lombok.*;

import java.time.OffsetDateTime;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CompanionViewResponse {

    private Long companionId;
    private String title;
    private String content;
    private List<CompanionTagResponse> tags;
    private int currentParticipants;
    private int maxParticipants;
    @JsonProperty("isParticipate")
    private boolean isParticipate;
    private String status;
    private OffsetDateTime createdAt;
    private UserSummaryResponse user;

//    public CompanionViewResponse(
//            Long companionId,
//            String title,
//            String content,
//            List<CompanionTagResponse> tags,
//            int currentParticipants,
//            int maxParticipants,
//            boolean isParticipate,
//            String profileImg,
//            Long userId,
//            String username,
//            String ageGroup,
//            String gender,
//            CompanionStatus status,
//            OffsetDateTime createdAt
//
//    ) {
//        this.companionId = companionId;
//        this.title = title;
//        this.content = content;
//        this.currentParticipants = currentParticipants;
//        this.maxParticipants = maxParticipants;
//        this.isParticipate = isParticipate;
//        this.status = status.name();
//        this.createdAt = createdAt;
//        this.tags = List.of();
//
//        this.user = UserSummaryResponse.builder()
//                .userId(userId)
//                .profileImg(profileImg)
//                .username(username)
//                .ageGroup(ageGroup)
//                .gender(gender)
//                .build();
//    }


    public CompanionViewResponse(
            Long companionId,
            String title,
            String content,
            List<CompanionTagResponse> tags,
            int currentParticipants,
            int maxParticipants,
            boolean isParticipate,
            String profileImg,
            Long userId,
            String username,
            String ageGroup,
            String gender,
            CompanionStatus status,
            OffsetDateTime createdAt

    ) {
        this.companionId = companionId;
        this.title = title;
        this.content = content;
        this.currentParticipants = currentParticipants;
        this.maxParticipants = maxParticipants;
        this.isParticipate = isParticipate;
        this.status = status.name();
        this.createdAt = createdAt;
        this.tags = List.of();

        this.user = UserSummaryResponse.builder()
                .userId(userId)
                .profileImg(profileImg)
                .username(username)
                .ageGroup(ageGroup)
                .gender(gender)
                .build();
    }


}
