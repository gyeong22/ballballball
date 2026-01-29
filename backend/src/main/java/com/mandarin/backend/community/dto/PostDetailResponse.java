package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.Post;
import com.mandarin.backend.community.entity.PostStatus;
import com.mandarin.backend.community.entity.ReactionType;
import lombok.Getter;

import java.time.OffsetDateTime;
import java.util.List;

@Getter
public class PostDetailResponse {
    private final Long postId;
    private final AuthorSummaryResponse author;
    private final CategorySummary category;
    private final String title;
    private final String content;
    private final List<PostMediaResponse> media;
    private final PostStatus status;
    private final PostStatsResponse stats;
    private final ReactionType myReaction;
    private final OffsetDateTime createdAt;
    private final OffsetDateTime updatedAt;

    private PostDetailResponse(
            Long postId,
            AuthorSummaryResponse author,
            CategorySummary category,
            String title,
            String content,
            List<PostMediaResponse> media,
            PostStatus status,
            PostStatsResponse stats,
            ReactionType myReaction,
            OffsetDateTime createdAt,
            OffsetDateTime updatedAt
    ) {
        this.postId = postId;
        this.author = author;
        this.category = category;
        this.title = title;
        this.content = content;
        this.media = media;
        this.status = status;
        this.stats = stats;
        this.myReaction = myReaction;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public static PostDetailResponse of(
            Post post,
            AuthorSummaryResponse author,
            List<PostMediaResponse> media,
            PostStatsResponse stats,
            ReactionType myReaction
    ) {
        return new PostDetailResponse(
                post.getId(),
                author,
                CategorySummary.of(post.getCategory()),
                post.getTitle(),
                post.getContent(),
                media,
                post.getStatus(),
                stats,
                myReaction,
                post.getCreatedAt(),
                post.getUpdatedAt()
        );
    }
}