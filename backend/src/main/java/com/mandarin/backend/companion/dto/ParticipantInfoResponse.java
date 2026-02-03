package com.mandarin.backend.companion.dto;


import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
@Builder
public class ParticipantInfoResponse {

    private Long applicationId;

    private Long userId;

    private String profileImageKey;

    private String nickname;


    public ParticipantInfoResponse(
            Long companionParticipantId,
            Long userId,
            String profileImageKey,
            String nickname
    ) {
        this.applicationId = companionParticipantId;
        this.userId = userId;
        this.profileImageKey = profileImageKey;
        this.nickname = nickname;
    }

}
