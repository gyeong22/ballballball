package com.mandarin.backend.companion.dto;


import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class ParticipantInfoResponse {

    private Long applicationId;

    private Long userId;

    private String profileImageUrl;

    private String nickname;

}
