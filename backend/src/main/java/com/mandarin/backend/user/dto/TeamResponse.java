package com.mandarin.backend.user.dto;

import com.mandarin.backend.user.entity.Team;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class TeamResponse {
    private Long teamId;
    private String name;
    private String code;

    public static TeamResponse from(Team team) {
        return TeamResponse.builder()
                .teamId(team.getTeamId())
                .name(team.getName())
                .code(team.getCode())
                .build();
    }
}
