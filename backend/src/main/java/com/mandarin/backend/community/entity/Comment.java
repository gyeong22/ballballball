package com.mandarin.backend.community.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(name = "comment")
public class Comment extends BaseEntity {


    // ERD: author_id NOT NULL
    @Column(name = "author_id", nullable = false)
    private Long authorId;

    // ERD: post_id NOT NULL
    @Column(name = "post_id", nullable = false)
    private Long postId;

    // ERD: content TEXT NULL (삭제 처리 위해 NULL 허용 그대로)
    @Column(columnDefinition = "text")
    private String content;

    @Column(name = "status", length = 20)
    @Enumerated(EnumType.STRING)
    private CommentStatus status;

    public static Comment of(Long authorId, Long postId, String content, CommentStatus status) {
        Comment c = new Comment();
        c.authorId = authorId;
        c.postId = postId;
        c.content = content;
        c.status = status != null ? status : CommentStatus.ACTIVE;
        return c;
    }

    public void updateContent(String content) {
        this.content = content;
    }

    public void activate() {
        this.status = CommentStatus.ACTIVE;
    }

    public void hide() {
        this.status = CommentStatus.HIDDEN;
    }

    public void markDeleted() {
        this.status = CommentStatus.DELETED;
    }
}
