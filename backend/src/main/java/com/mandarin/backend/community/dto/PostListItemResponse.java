package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.Post;

import java.time.OffsetDateTime;

public class PostListItemResponse {
    private Long postId;
    private CategorySummary category;
    private String title;
    private String preview;
    private Long authorId;
    private PostStatsResponse stats;
    private OffsetDateTime createdAt;

    private PostListItemResponse(
            Long postId,
            CategorySummary category,
            String title,
            String preview,
            Long authorId,
            PostStatsResponse stats,
            OffsetDateTime createdAt
    ) {
        this.postId = postId;
        this.category = category;
        this.title = title;
        this.preview = preview;
        this.authorId = authorId;
        this.stats = stats;
        this.createdAt = createdAt;
    }

    public static PostListItemResponse of(Post post, String preview, PostStatsResponse stats) {
        return new PostListItemResponse(
                post.getId(),
                CategorySummary.of(post.getCategory()),
                post.getTitle(),
                preview,
                post.getAuthorId(),
                stats,
                post.getCreatedAt()
        );
    }

    public Long getPostId() { return postId; }
    public CategorySummary getCategory() { return category; }
    public String getTitle() { return title; }
    public String getPreview() { return preview; }
    public Long getAuthorId() { return authorId; }
    public PostStatsResponse getStats() { return stats; }
    public OffsetDateTime getCreatedAt() { return createdAt; }
}
