package com.mandarin.backend.community.dto;

import com.mandarin.backend.companion.dto.UserSummaryResponse;

public class AuthorSummaryResponse {
    private final Long userId;
    private final String nickname;
    private final String profileImageUrl;

    private AuthorSummaryResponse(Long userId, String nickname, String profileImageUrl) {
        this.userId = userId;
        this.nickname = nickname;
        this.profileImageUrl = profileImageUrl;
    }

    public static AuthorSummaryResponse of(Long userId, String nickname, String profileImageUrl) {
        return new AuthorSummaryResponse(userId, nickname, profileImageUrl);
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
    public String getProfileImageUrl() { return profileImageUrl; }
}