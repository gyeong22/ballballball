package com.mandarin.backend.user.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class ProfileUpdateResponse {
    private String profileImageUrl;
    private String nickname;
    private String comment;
}
