package com.mandarin.backend.user.service;

import com.mandarin.backend.user.dto.*;
import jakarta.validation.Valid;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

public interface UserService {
    List<TeamResponse> getTeams();
    List<BaseballLevelResponse> getBaseballLevels();
    NicknameCheckResponse checkNicknameAvailable(String rawNickname);

    OnboardingCompleteResponse completeOnboarding(Long userId, @Valid OnboardingCompleteRequest req);
    UserResponse getMyProfile(Long userId);

    ProfileUpdateResponse updateMyProfile(Long userId, String nickname, String comment, MultipartFile profileImage);

    ProfileImageUpdateResponse updateProfileImage(Long userId, @Valid ProfileImageUpdateRequest req);
}
