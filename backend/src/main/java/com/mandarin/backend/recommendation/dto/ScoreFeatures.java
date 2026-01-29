package com.mandarin.backend.recommendation.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotNull;
import lombok.*;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ScoreFeatures {

    @NotNull
    @JsonProperty("sim_user_companion_profile") // 유저 성향 벡터 vs 동행 프로필 벡터 코사인 유사도
    private Double simUserCompanionProfile;

    @NotNull
    @JsonProperty("sim_user_companion_content") // 유저 성향 벡터 vs 동행 제목/설명 임베딩 코사인 유사도
    private Double simUserCompanionContent;

    @NotNull // 동행의 프로필 벡터 연관: 현재 참여 인원
    @JsonProperty("companion_profile_count")
    private Integer companionProfileCount;

    @NotNull
    @JsonProperty("meeting_age_hours") // 동행의 생성 시간
    private Double meetingAgeHours;

    @NotNull // 여석 수
    @JsonProperty("remaining_slots")
    private Integer remainingSlots;
}
