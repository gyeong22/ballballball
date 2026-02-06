package com.mandarin.backend.community.service;

import com.mandarin.backend.community.dto.PostCreateRequest;
import com.mandarin.backend.community.dto.PostDetailResponse;
import com.mandarin.backend.community.dto.PostListResponse;
import com.mandarin.backend.community.dto.PostUpdateRequest;

public interface PostService {
    PostDetailResponse createPost(Long authorId, PostCreateRequest request);
    PostListResponse listPosts(Long categoryId, Long cursor, int size, String sort, Long viewerId);
    PostDetailResponse getPostDetail(Long postId, Long viewerId);
    PostDetailResponse updatePost(Long authorId, Long postId, PostUpdateRequest request);
    void deletePost(Long authorId, Long postId);
}
