package com.mandarin.backend.user.dto;

import com.mandarin.backend.auth.dto.TokenResponse;
import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class OnboardingCompleteResponse {
    private Long userId;
    private String nickname;
    private Long favoriteTeamId;
    private String baseballLevel; // NEWBIE / VETERAN
    private boolean signupCompleted;
    private TokenResponse token;
}
