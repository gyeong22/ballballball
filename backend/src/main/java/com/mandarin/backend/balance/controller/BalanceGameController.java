package com.mandarin.backend.balance.controller;

import com.mandarin.backend.balance.dto.BalanceGameActiveResponse;
import com.mandarin.backend.balance.dto.BalanceVoteRequest;
import com.mandarin.backend.balance.dto.BalanceVoteResponse;
import com.mandarin.backend.balance.service.BalanceGameService;
import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.security.principal.UserPrincipal;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/balance-games")
public class BalanceGameController {

    private final BalanceGameService balanceGameService;

    @GetMapping
    public ApiResponse<BalanceGameActiveResponse> getAllGames(
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        Long userId = principal != null ? principal.getUserId() : null;
        return ApiResponse.success(balanceGameService.getAllGames(userId));
    }

    @GetMapping("/active")
    public ApiResponse<BalanceGameActiveResponse> getActiveGames(
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        Long userId = principal != null ? principal.getUserId() : null;
        return ApiResponse.success(balanceGameService.getActiveGames(userId));
    }

    // TODO: 테스트용 수동 생성 API — 배포 전 제거
    @PostMapping("/generate")
    public ApiResponse<Void> generate() {
        balanceGameService.generateDailyGame();
        return ApiResponse.success(null);
    }

    @PostMapping("/{postId}/vote")
    public ApiResponse<BalanceVoteResponse> vote(
            @PathVariable Long postId,
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody BalanceVoteRequest request
    ) {
        return ApiResponse.success(balanceGameService.vote(principal.getUserId(), postId, request));
    }
}
