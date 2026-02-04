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
    private final int likeCount;
    private final boolean likedByMe;
    private final OffsetDateTime createdAt;
    private final OffsetDateTime updatedAt;
    private final OffsetDateTime editedAt;
    private final boolean edited;

    private CommentResponse(
            Long commentId,
            Long postId,
            AuthorSummaryResponse author,
            String content,
            CommentStatus status,
            int likeCount,
            boolean likedByMe,
            OffsetDateTime createdAt,
            OffsetDateTime updatedAt,
            OffsetDateTime editedAt,
            boolean edited
    ) {
        this.commentId = commentId;
        this.postId = postId;
        this.author = author;
        this.content = content;
        this.status = status;
        this.likeCount = likeCount;
        this.likedByMe = likedByMe;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
        this.editedAt = editedAt;
        this.edited = edited;
    }

    public static CommentResponse of(Comment comment, AuthorSummaryResponse author, boolean likedByMe) {

        OffsetDateTime editedAt = comment.getEditedAt();
        boolean edited = editedAt != null;

        return new CommentResponse(
                comment.getId(),
                comment.getPostId(),
                author,
                comment.getContent(),
                comment.getStatus(),
                comment.getLikeCount(),
                likedByMe,
                comment.getCreatedAt(),
                comment.getUpdatedAt(),
                editedAt,
                edited
        );
    }
}
