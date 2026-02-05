package com.mandarin.backend.companion.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class UserSummaryResponse {
    private Long userId;
    private String nickname;
    private String ageRange;
    private String gender;
    private String profileImg;
}
