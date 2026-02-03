package com.mandarin.backend.community.dto;

import com.mandarin.backend.companion.dto.UserSummaryResponse;

public class AuthorSummaryResponse {
    private final Long userId;
    private final String nickname;
    private final String profileImageKey;

    private AuthorSummaryResponse(Long userId, String nickname, String profileImageKey) {
        this.userId = userId;
        this.nickname = nickname;
        this.profileImageKey = profileImageKey;
    }

    public static AuthorSummaryResponse of(Long userId, String nickname, String profileImageKey) {
        return new AuthorSummaryResponse(userId, nickname, profileImageKey);
    }

    public static AuthorSummaryResponse from(UserSummaryResponse userSummary) {
        if (userSummary == null) return null;
        return new AuthorSummaryResponse(
                userSummary.getUserId(),
                userSummary.getUsername(),
                userSummary.getProfileImg()
        );
    }

    public Long getUserId() { return userId; }
    public String getNickname() { return nickname; }
    public String getProfileImageKey() { return profileImageKey; }
}