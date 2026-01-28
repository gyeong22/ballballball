package com.mandarin.backend.companion.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class UserSummaryResponse {

    private Long userId;
    private String profileImg;
    private String username;
    private String ageGroup;
    private String gender;
}
