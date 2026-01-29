package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.Comment;
import com.mandarin.backend.community.entity.CommentStatus;
import lombok.Getter;

@Getter
public class CommentResponse {

    private final Long commentId;
    private final Long postId;
    private final AuthorSummaryResponse author;
    private final String content;
    private final CommentStatus status;

    private CommentResponse(
            Long commentId,
            Long postId,
            AuthorSummaryResponse author,
            String content,
            CommentStatus status
    ) {
        this.commentId = commentId;
        this.postId = postId;
        this.author = author;
        this.content = content;
        this.status = status;
    }

    public static CommentResponse of(Comment comment, AuthorSummaryResponse author) {
        return new CommentResponse(
                comment.getId(),
                comment.getPostId(),
                author,
                comment.getContent(),
                comment.getStatus()
        );
    }
}