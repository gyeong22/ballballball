package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.PostReaction;
import com.mandarin.backend.community.entity.ReactionType;
import lombok.Getter;

@Getter
public class ReactionResponse {

    private Long postId;
    private ReactionType reactionType;

    private ReactionResponse(Long postId, ReactionType reactionType) {
        this.postId = postId;
        this.reactionType = reactionType;
    }

    public static ReactionResponse of(PostReaction reaction) {
        return new ReactionResponse(
                reaction.getPostId(),
                reaction.getReactionType()
        );
    }

    public Long getPostId() { return postId; }
    public ReactionType getReactionType() { return reactionType; }
}
