package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.Post;
import com.mandarin.backend.community.entity.PostStatus;
import com.mandarin.backend.community.entity.ReactionType;

import java.time.OffsetDateTime;
import java.util.List;

public class PostDetailResponse {
    private Long postId;
    private Long authorId;
    private CategorySummary category;
    private String title;
    private String content;
    private List<String> images;
    private PostStatus status;
    private PostStatsResponse stats;
    private ReactionType myReaction;
    private OffsetDateTime createdAt;
    private OffsetDateTime updatedAt;

    private PostDetailResponse(
            Long postId,
            Long authorId,
            CategorySummary category,
            String title,
            String content,
            List<String> images,
            PostStatus status,
            PostStatsResponse stats,
            ReactionType myReaction,
            OffsetDateTime createdAt,
            OffsetDateTime updatedAt
    ) {
        this.postId = postId;
        this.authorId = authorId;
        this.category = category;
        this.title = title;
        this.content = content;
        this.images = images;
        this.status = status;
        this.stats = stats;
        this.myReaction = myReaction;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public static PostDetailResponse of(Post post, List<String> images, PostStatsResponse stats, ReactionType myReaction) {
        return new PostDetailResponse(
                post.getId(),
                post.getAuthorId(),
                CategorySummary.of(post.getCategory()),
                post.getTitle(),
                post.getContent(),
                images,
                post.getStatus(),
                stats,
                myReaction,
                post.getCreatedAt(),
                post.getUpdatedAt()
        );
    }

    public Long getPostId() { return postId; }
    public Long getAuthorId() { return authorId; }
    public CategorySummary getCategory() { return category; }
    public String getTitle() { return title; }
    public String getContent() { return content; }
    public List<String> getImages() { return images; }
    public PostStatus getStatus() { return status; }
    public PostStatsResponse getStats() { return stats; }
    public ReactionType getMyReaction() { return myReaction; }
    public OffsetDateTime getCreatedAt() { return createdAt; }
    public OffsetDateTime getUpdatedAt() { return updatedAt; }
}
