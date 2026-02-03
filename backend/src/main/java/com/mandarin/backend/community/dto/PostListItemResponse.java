package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.Post;

import java.time.OffsetDateTime;

public class PostListItemResponse {
    private final Long postId;
    private final CategorySummary category;
    private final String title;
    private final String preview;
    private final String thumbnailUrl;
    private final AuthorSummaryResponse author;
    private final PostStatsResponse stats;
    private final OffsetDateTime createdAt;
    private final OffsetDateTime updatedAt;

    private PostListItemResponse(
            Long postId,
            CategorySummary category,
            String title,
            String preview,
            String thumbnailUrl,
            AuthorSummaryResponse author,
            PostStatsResponse stats,
            OffsetDateTime createdAt,
            OffsetDateTime updatedAt
    ) {
        this.postId = postId;
        this.category = category;
        this.title = title;
        this.preview = preview;
        this.thumbnailUrl = thumbnailUrl;
        this.author = author;
        this.stats = stats;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public static PostListItemResponse of(
            Post post,
            String preview,
            String thumbnailUrl,
            AuthorSummaryResponse author,
            PostStatsResponse stats
    ) {
        return new PostListItemResponse(
                post.getId(),
                CategorySummary.of(post.getCategory()),
                post.getTitle(),
                preview,
                thumbnailUrl,
                author,
                stats,
                post.getCreatedAt(),
                post.getUpdatedAt()
        );
    }

    public Long getPostId() { return postId; }
    public CategorySummary getCategory() { return category; }
    public String getTitle() { return title; }
    public String getPreview() { return preview; }
    public String getThumbnailUrl() { return thumbnailUrl; }
    public AuthorSummaryResponse getAuthor() { return author; }
    public PostStatsResponse getStats() { return stats; }
    public OffsetDateTime getCreatedAt() { return createdAt; }
    public OffsetDateTime getUpdatedAt() { return updatedAt; }
}
