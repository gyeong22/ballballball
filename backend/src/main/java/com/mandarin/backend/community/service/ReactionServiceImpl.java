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
import com.mandarin.backend.notification.dto.NotificationEvent;
import com.mandarin.backend.notification.entity.NotificationType;
import com.mandarin.backend.notification.producer.NotificationProducer;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Objects;
import java.util.Optional;

@Service
public class ReactionServiceImpl implements ReactionService {

    private final PostRepository postRepository;
    private final PostReactionRepository postReactionRepository;
    private final PostStatsRepository postStatsRepository;
    // 알람
    private final NotificationProducer notificationProducer;

    public ReactionServiceImpl(
            PostRepository postRepository,
            PostReactionRepository postReactionRepository,
            PostStatsRepository postStatsRepository, NotificationProducer notificationProducer
    ) {
        this.postRepository = postRepository;
        this.postReactionRepository = postReactionRepository;
        this.postStatsRepository = postStatsRepository;
        this.notificationProducer = notificationProducer;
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


        // 저장후 알람
        // 좋아요 킬때만 알람, 본인글에 누를때는 제외
        ReactionType after = reaction.getReactionType();

        boolean likedAdded = (before != ReactionType.LIKE && after == ReactionType.LIKE);
        if (likedAdded && !Objects.equals(post.getAuthorId(), userId)) {
            notificationProducer.send(new NotificationEvent(
                    post.getAuthorId(),// receiver
                    userId,// sender
                    NotificationType.COMMUNITY_REACTION,
                    post.getId(),// referenceId
                    "내 게시글에 좋아요가 눌렸습니다."
            ));
        }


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
