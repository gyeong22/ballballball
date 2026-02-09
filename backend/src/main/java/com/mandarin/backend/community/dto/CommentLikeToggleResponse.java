package com.mandarin.backend.community.dto;

public class CommentLikeToggleResponse {

    private final Long commentId;
    private final boolean liked;
    private final long likeCount;

    public CommentLikeToggleResponse(Long commentId, boolean liked, long likeCount) {
        this.commentId = commentId;
        this.liked = liked;
        this.likeCount = likeCount;
    }

    public Long getCommentId() {
        return commentId;
    }

    public boolean isLiked() {
        return liked;
    }

    public long getLikeCount() {
        return likeCount;
    }
}
