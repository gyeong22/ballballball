package com.mandarin.backend.balance.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.community.dto.*;
import com.mandarin.backend.community.service.CommentService;
import com.mandarin.backend.security.principal.UserPrincipal;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/balance-games")
public class BalanceGameCommentController {

    private final CommentService commentService;

    @PostMapping("/{postId}/comments")
    public ResponseEntity<ApiResponse<CommentResponse>> create(
            @PathVariable Long postId,
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody CommentCreateRequest request
    ) {
        CommentResponse response = commentService.createComment(principal.getUserId(), postId, request);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.success(response));
    }

    @GetMapping("/{postId}/comments")
    public ApiResponse<CommentListResponse> list(
            @PathVariable Long postId,
            @RequestParam(required = false) Long cursor,
            @RequestParam(defaultValue = "50") int size,
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        Long viewerId = principal == null ? null : principal.getUserId();
        return ApiResponse.success(commentService.listComments(postId, cursor, size, viewerId));
    }

    @PatchMapping("/comments/{commentId}")
    public ApiResponse<CommentResponse> update(
            @PathVariable Long commentId,
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody CommentUpdateRequest request
    ) {
        return ApiResponse.success(commentService.updateComment(principal.getUserId(), commentId, request));
    }

    @DeleteMapping("/comments/{commentId}")
    public ApiResponse<Void> delete(
            @PathVariable Long commentId,
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        commentService.deleteComment(principal.getUserId(), commentId);
        return ApiResponse.success(null);
    }

    @PostMapping("/comments/{commentId}/likes")
    public ApiResponse<CommentLikeToggleResponse> like(
            @PathVariable Long commentId,
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        return ApiResponse.success(commentService.toggleLike(principal.getUserId(), commentId));
    }
}
