package com.mandarin.backend.user.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.security.principal.UserPrincipal;
import com.mandarin.backend.user.dto.*;
import com.mandarin.backend.user.service.UserService;
import jakarta.validation.Valid;
import org.springframework.http.MediaType;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@RestController
@RequestMapping("/api/v1/users")
public class UserController {
    private final UserService userService;
    public UserController(UserService userService){
        this.userService = userService;
    }

    @GetMapping("/teams")
    public ApiResponse<List<TeamResponse>> getTeams(){
        return ApiResponse.success(userService.getTeams());
    }

    @GetMapping("/baseball-level")
    public ApiResponse<List<BaseballLevelResponse>> getBaseballLevel(){
        return ApiResponse.success(userService.getBaseballLevels());
    }

    @GetMapping("/check-nickname")
    public ApiResponse<NicknameCheckResponse> checkNickname(@RequestParam String nickname){
        NicknameCheckResponse response = userService.checkNicknameAvailable(nickname);
        return ApiResponse.success(response);
    }

    @PatchMapping("/me/profile")
    public ApiResponse<OnboardingCompleteResponse> complete(@AuthenticationPrincipal UserPrincipal principal,
            @Valid @RequestBody OnboardingCompleteRequest req) {
        return ApiResponse.success("PROFILE_UPDATED", userService.completeOnboarding(principal.getUserId(), req));
    }

    @GetMapping("/me")
    public ApiResponse<UserResponse> getMyProfile(@AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal.getUserId();
        return ApiResponse.success(userService.getMyProfile(userId));
    }

    @PatchMapping(value = "/me", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ApiResponse<ProfileUpdateResponse> updateMyProfile(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestParam(required = false) String nickname,
            @RequestParam(required = false) String comment,
            @RequestParam(required = false) MultipartFile profileImage
    ) {
        ProfileUpdateResponse res = userService.updateMyProfile(
                principal.getUserId(), nickname, comment, profileImage
        );
        return ApiResponse.success("프로필이 수정되었습니다.", res);
    }

    // profile img
    @PatchMapping("/me/profile-image")
    public ApiResponse<ProfileImageUpdateResponse> updateProfileImage(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody @Valid ProfileImageUpdateRequest req
    ) {
        return ApiResponse.success(userService.updateProfileImage(principal.getUserId(), req));
    }


}
