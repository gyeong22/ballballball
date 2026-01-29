package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.PostStats;

public class PostStatsResponse {
    private int viewCount;
    private int likeCount;
    private int commentCount;

    private PostStatsResponse(int viewCount, int likeCount, int commentCount) {
        this.viewCount = viewCount;
        this.likeCount = likeCount;
        this.commentCount = commentCount;
    }

    public static PostStatsResponse of(PostStats stats) {
        return new PostStatsResponse(stats.getViewCount(), stats.getLikeCount(), stats.getCommentCount());
    }

    public static PostStatsResponse empty() {
        return new PostStatsResponse(0, 0, 0);
    }

    public int getViewCount() { return viewCount; }
    public int getLikeCount() { return likeCount; }
    public int getCommentCount() { return commentCount; }
}
