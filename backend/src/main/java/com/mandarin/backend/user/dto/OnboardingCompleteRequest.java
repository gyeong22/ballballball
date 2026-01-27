package com.mandarin.backend.user.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.Getter;

@Getter
public class OnboardingCompleteRequest {
    @NotBlank(message="닉네임은 필수입니다.")
    @Size(min=2, max=12, message="닉네임은 2~12자여야 합니다.")
    @Pattern(regexp="^[a-zA-Z0-9가-힣_]+$", message="닉네임은 영문/숫자/한글/_ 만 가능합니다.")
    private String nickname;

    @NotNull(message="팀 선택은 필수입니다.")
    private Long teamId;

    @NotNull(message="덕력 레벨은 필수입니다.")
    private String level;
}
