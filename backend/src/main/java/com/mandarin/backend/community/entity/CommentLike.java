package com.mandarin.backend.community.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;


@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(name = "comment_like", uniqueConstraints = @UniqueConstraint(
        name = "ux_comment_like_comment_user",
        columnNames = {"comment_id", "user_id"}))
public class CommentLike extends BaseEntity {

    @Column(name="comment_id", nullable=false)
    private Long commentId;

    @Column(name="user_id", nullable=false)
    private Long userId;

    public static CommentLike of(Long commentId, Long userId) {
        CommentLike cl = new CommentLike();
        cl.commentId = commentId;
        cl.userId = userId;
        return cl;
    }


}
