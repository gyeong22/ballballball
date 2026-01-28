package com.mandarin.backend.community.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.community.dto.ReactionRequest;
import com.mandarin.backend.community.dto.ReactionResponse;
import com.mandarin.backend.community.dto.ReactionToggleResponse;
import com.mandarin.backend.community.service.ReactionService;
import com.mandarin.backend.security.principal.UserPrincipal;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/community/posts/{postId}/reactions")
public class ReactionController {

    private final ReactionService reactionService;

    public ReactionController(ReactionService reactionService) {
        this.reactionService = reactionService;
    }

    @PostMapping
    public ApiResponse<ReactionToggleResponse> toggle(
            @PathVariable Long postId,
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody ReactionRequest request
    ) {
        return ApiResponse.success(reactionService.toggleReaction(principal.getUserId(), postId, request));
    }

    @GetMapping("/me")
    public ApiResponse<ReactionResponse> me(
            @PathVariable Long postId,
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        return ApiResponse.success(reactionService.getMyReaction(principal.getUserId(), postId));
    }
}
