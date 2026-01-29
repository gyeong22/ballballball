package com.mandarin.backend.recommendation.event;

import com.mandarin.backend.recommendation.service.UserEmbeddingService.ReactionType;
import lombok.Getter;
import lombok.RequiredArgsConstructor;

@Getter
@RequiredArgsConstructor
public class PostReactionEvent {
    private final Long userId;
    private final Long postId;
    private final ReactionType reactionType; // LIKE/DISLIKE
}
