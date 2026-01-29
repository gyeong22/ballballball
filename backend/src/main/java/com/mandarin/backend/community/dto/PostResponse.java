package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.Post;
import com.mandarin.backend.community.entity.PostStats;
import com.mandarin.backend.community.entity.PostStatus;

public class PostResponse {

    private Long postId;
    private Long authorId;
    private Long categoryId;
    private String title;
    private String content;
    private PostStatus status;

    private int viewCount;
    private int likeCount;
    private int commentCount;

    private PostResponse(
            Long postId,
            Long authorId,
            Long categoryId,
            String title,
            String content,
            PostStatus status,
            int viewCount,
            int likeCount,
            int commentCount
    ) {
        this.postId = postId;
        this.authorId = authorId;
        this.categoryId = categoryId;
        this.title = title;
        this.content = content;
        this.status = status;
        this.viewCount = viewCount;
        this.likeCount = likeCount;
        this.commentCount = commentCount;
    }

    public static PostResponse of(Post post, PostStats stats) {
        return new PostResponse(
                post.getId(),
                post.getAuthorId(),
                post.getCategory().getId(),
                post.getTitle(),
                post.getContent(),
                post.getStatus(),
                stats.getViewCount(),
                stats.getLikeCount(),
                stats.getCommentCount()
        );
    }

    public Long getPostId() { return postId; }
    public Long getAuthorId() { return authorId; }
    public Long getCategoryId() { return categoryId; }
    public String getTitle() { return title; }
    public String getContent() { return content; }
    public PostStatus getStatus() { return status; }
    public int getViewCount() { return viewCount; }
    public int getLikeCount() { return likeCount; }
    public int getCommentCount() { return commentCount; }
}
