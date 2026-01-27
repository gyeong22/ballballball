package com.mandarin.backend.user.dto;

import lombok.Getter;

@Getter
public class OnboardingRequest {
    private String nickname;
    private Long favoriteTeamId;
    private String baseballLevel;
}
