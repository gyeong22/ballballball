package com.mandarin.backend.user.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.security.principal.UserPrincipal;
import com.mandarin.backend.user.dto.*;
import com.mandarin.backend.user.service.UserService;
import jakarta.validation.Valid;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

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
        return ApiResponse.success("PROFILE_UPDATED", userService.completeResponse(principal.getUserId(), req));

    }

}
