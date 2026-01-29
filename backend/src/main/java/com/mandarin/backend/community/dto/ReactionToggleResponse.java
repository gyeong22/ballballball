package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.ReactionType;

public class ReactionToggleResponse {
    private Long postId;
    private ReactionType myReaction;
    private PostStatsResponse stats;

    public ReactionToggleResponse(Long postId, ReactionType myReaction, PostStatsResponse stats) {
        this.postId = postId;
        this.myReaction = myReaction;
        this.stats = stats;
    }

    public Long getPostId() { return postId; }
    public ReactionType getMyReaction() { return myReaction; }
    public PostStatsResponse getStats() { return stats; }
}
