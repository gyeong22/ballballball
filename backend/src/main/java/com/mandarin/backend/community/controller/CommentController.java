package com.mandarin.backend.community.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.community.dto.CommentCreateRequest;
import com.mandarin.backend.community.dto.CommentListResponse;
import com.mandarin.backend.community.dto.CommentResponse;
import com.mandarin.backend.community.dto.CommentUpdateRequest;
import com.mandarin.backend.community.service.CommentService;
import com.mandarin.backend.security.principal.UserPrincipal;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/community")
public class CommentController {

    private final CommentService commentService;

    public CommentController(CommentService commentService) {
        this.commentService = commentService;
    }

    @PostMapping("/posts/{postId}/comments")
    public ResponseEntity<ApiResponse<CommentResponse>> create(
            @PathVariable Long postId,
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody CommentCreateRequest request
    ) {
        CommentResponse response = commentService.createComment(principal.getUserId(), postId, request);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.success(response));
    }

    @GetMapping("/posts/{postId}/comments")
    public ApiResponse<CommentListResponse> list(
            @PathVariable Long postId,
            @RequestParam(required = false) Long cursor,
            @RequestParam(defaultValue = "50") int size
    ) {
        return ApiResponse.success(commentService.listComments(postId, cursor, size));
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
}
