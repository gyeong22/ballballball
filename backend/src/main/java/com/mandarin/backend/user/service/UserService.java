package com.mandarin.backend.user.service;

import com.mandarin.backend.user.dto.*;
import jakarta.validation.Valid;

import java.util.List;

public interface UserService {
    List<TeamResponse> getTeams();
    List<BaseballLevelResponse> getBaseballLevels();
    NicknameCheckResponse checkNicknameAvailable(String rawNickname);

    OnboardingCompleteResponse completeResponse(Long userId, @Valid OnboardingCompleteRequest req);
}
