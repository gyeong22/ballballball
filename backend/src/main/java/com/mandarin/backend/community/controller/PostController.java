package com.mandarin.backend.community.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.community.dto.PostCreateRequest;
import com.mandarin.backend.community.dto.PostDetailResponse;
import com.mandarin.backend.community.dto.PostListResponse;
import com.mandarin.backend.community.dto.PostUpdateRequest;
import com.mandarin.backend.community.service.PostService;
import com.mandarin.backend.security.principal.UserPrincipal;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/community/posts")
public class PostController {

    private final PostService postService;


    @PostMapping
    public ResponseEntity<ApiResponse<PostDetailResponse>> create(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody PostCreateRequest request
    ) {
        PostDetailResponse response = postService.createPost(principal.getUserId(), request);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.success(response));
    }

    @GetMapping
    public ApiResponse<PostListResponse> list(
            @RequestParam(required = false) Long categoryId,
            @RequestParam(required = false) Long cursor,
            @RequestParam(defaultValue = "30") int size,
            @RequestParam(defaultValue = "LATEST") String sort,
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        Long viewerId = principal != null ? principal.getUserId() : null;
        return ApiResponse.success(postService.listPosts(categoryId, cursor, size, sort, viewerId));
    }

    @GetMapping("/{postId}")
    public ApiResponse<PostDetailResponse> detail(
            @PathVariable Long postId,
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        Long viewerId = principal != null ? principal.getUserId() : null;
        return ApiResponse.success(postService.getPostDetail(postId, viewerId));
    }

    @PatchMapping("/{postId}")
    public ApiResponse<PostDetailResponse> update(
            @PathVariable Long postId,
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody PostUpdateRequest request
    ) {
        return ApiResponse.success(postService.updatePost(principal.getUserId(), postId, request));
    }

    @DeleteMapping("/{postId}")
    public ApiResponse<Void> delete(
            @PathVariable Long postId,
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        postService.deletePost(principal.getUserId(), postId);
        return ApiResponse.success(null);
    }
}
