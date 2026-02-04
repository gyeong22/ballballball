package com.mandarin.backend.community.service;

import com.mandarin.backend.community.dto.CommentCreateRequest;
import com.mandarin.backend.community.dto.CommentLikeToggleResponse;
import com.mandarin.backend.community.dto.CommentListResponse;
import com.mandarin.backend.community.dto.CommentResponse;
import com.mandarin.backend.community.dto.CommentUpdateRequest;

public interface CommentService {
    CommentResponse createComment(Long authorId, Long postId, CommentCreateRequest request);
    CommentListResponse listComments(Long postId, Long cursor, int size, Long viewerId);
    CommentResponse updateComment(Long authorId, Long commentId, CommentUpdateRequest request);
    void deleteComment(Long authorId, Long commentId);
    CommentLikeToggleResponse toggleLike(Long userId, Long commentId);
}
