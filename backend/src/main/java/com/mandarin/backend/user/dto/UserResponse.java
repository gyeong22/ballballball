package com.mandarin.backend.user.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

import java.math.BigDecimal;

@Getter
@AllArgsConstructor
public class UserResponse {
    private String profileImageKey;
    private String nickname;
    private String email;
    private String comment;
    private BigDecimal companionTemperature;
    private String favoriteTeam;
    private long gameCount;
    private long companionCount;
    private boolean canEdit;
}
