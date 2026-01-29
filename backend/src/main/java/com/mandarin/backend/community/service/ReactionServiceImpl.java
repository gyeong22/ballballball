package com.mandarin.backend.community.service;

import com.mandarin.backend.community.dto.PostStatsResponse;
import com.mandarin.backend.community.dto.ReactionRequest;
import com.mandarin.backend.community.dto.ReactionResponse;
import com.mandarin.backend.community.dto.ReactionToggleResponse;
import com.mandarin.backend.community.entity.Post;
import com.mandarin.backend.community.entity.PostReaction;
import com.mandarin.backend.community.entity.PostStatus;
import com.mandarin.backend.community.entity.ReactionType;
import com.mandarin.backend.community.repository.PostReactionRepository;
import com.mandarin.backend.community.repository.PostRepository;
import com.mandarin.backend.community.repository.PostStatsRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;

@Service
public class ReactionServiceImpl implements ReactionService {

    private final PostRepository postRepository;
    private final PostReactionRepository postReactionRepository;
    private final PostStatsRepository postStatsRepository;

    public ReactionServiceImpl(
            PostRepository postRepository,
            PostReactionRepository postReactionRepository,
            PostStatsRepository postStatsRepository
    ) {
        this.postRepository = postRepository;
        this.postReactionRepository = postReactionRepository;
        this.postStatsRepository = postStatsRepository;
    }

    @Override
    @Transactional
    public ReactionToggleResponse toggleReaction(Long userId, Long postId, ReactionRequest request) {
        Post post = postRepository.findByIdAndStatus(postId, PostStatus.ACTIVE)
                .orElseThrow(() -> new IllegalArgumentException("POST_NOT_FOUND"));

        ReactionType requested = request.getType();
        if (requested == null) {
            throw new IllegalArgumentException("REACTION_REQUIRED");
        }

        Optional<PostReaction> existing = postReactionRepository.findByPostIdAndUserId(postId, userId);
        PostReaction reaction = existing.orElseGet(() -> PostReaction.of(userId, postId, null));

        ReactionType before = reaction.getReactionType();
        reaction.toggle(requested);
        postReactionRepository.save(reaction);

        int delta = likeDelta(before, reaction.getReactionType());
        if (delta != 0) {
            postStatsRepository.changeLikeCount(postId, delta);
        }

        PostStatsResponse stats = postStatsRepository.findById(postId)
                .map(PostStatsResponse::of)
                .orElseGet(PostStatsResponse::empty);

        return new ReactionToggleResponse(post.getId(), reaction.getReactionType(), stats);
    }

    @Override
    @Transactional(readOnly = true)
    public ReactionResponse getMyReaction(Long userId, Long postId) {
        postRepository.findByIdAndStatus(postId, PostStatus.ACTIVE)
                .orElseThrow(() -> new IllegalArgumentException("POST_NOT_FOUND"));
        PostReaction reaction = postReactionRepository.findByPostIdAndUserId(postId, userId)
                .orElseGet(() -> PostReaction.of(userId, postId, null));
        return ReactionResponse.of(reaction);
    }

    private int likeDelta(ReactionType before, ReactionType after) {
        boolean beforeLike = before == ReactionType.LIKE;
        boolean afterLike = after == ReactionType.LIKE;
        if (beforeLike == afterLike) return 0;
        return afterLike ? 1 : -1;
    }
}
