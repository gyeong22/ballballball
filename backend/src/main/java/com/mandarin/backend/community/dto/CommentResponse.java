package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.Comment;
import com.mandarin.backend.community.entity.CommentStatus;
import lombok.Getter;

@Getter
public class CommentResponse {

    private Long commentId;
    private Long postId;
    private Long authorId;
    private String content;
    private CommentStatus status;

    private CommentResponse(
            Long commentId,
            Long postId,
            Long authorId,
            String content,
            CommentStatus status
    ) {
        this.commentId = commentId;
        this.postId = postId;
        this.authorId = authorId;
        this.content = content;
        this.status = status;
    }

    public static CommentResponse of(Comment comment) {
        return new CommentResponse(
                comment.getId(),
                comment.getPostId(),
                comment.getAuthorId(),
                comment.getContent(),
                comment.getStatus()
        );
    }

    public Long getCommentId() { return commentId; }
    public Long getPostId() { return postId; }
    public Long getAuthorId() { return authorId; }
    public String getContent() { return content; }
    public CommentStatus getStatus() { return status; }
}
