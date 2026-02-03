package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.Comment;
import com.mandarin.backend.community.entity.CommentStatus;
import lombok.Getter;

import java.time.OffsetDateTime;

@Getter
public class CommentResponse {

    private final Long commentId;
    private final Long postId;
    private final AuthorSummaryResponse author;
    private final String content;
    private final CommentStatus status;
    private final OffsetDateTime createdAt;
    private final OffsetDateTime updatedAt;

    private CommentResponse(
            Long commentId,
            Long postId,
            AuthorSummaryResponse author,
            String content,
            CommentStatus status,
            OffsetDateTime createdAt,
            OffsetDateTime updatedAt
    ) {
        this.commentId = commentId;
        this.postId = postId;
        this.author = author;
        this.content = content;
        this.status = status;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public static CommentResponse of(Comment comment, AuthorSummaryResponse author) {
        return new CommentResponse(
                comment.getId(),
                comment.getPostId(),
                author,
                comment.getContent(),
                comment.getStatus(),
                comment.getCreatedAt(),
                comment.getUpdatedAt()
        );
    }
}
