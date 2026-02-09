package com.mandarin.backend.community.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(name = "comment")
public class Comment extends BaseEntity {

    @Column(name = "author_id", nullable = false)
    private Long authorId;

    @Column(name = "post_id", nullable = false)
    private Long postId;

    // 삭제 처리 위해 NULL 허용 그대로
    @Column(columnDefinition = "text")
    private String content;

    @Column(name = "status", length = 20)
    @Enumerated(EnumType.STRING)
    private CommentStatus status;

    // 댓글 좋아요 추가
    @Column(name = "like_count", nullable = false)
    private int likeCount;

    @Column(name = "edited_at")
    private OffsetDateTime editedAt;

    public static Comment of(Long authorId, Long postId, String content, CommentStatus status) {
        Comment c = new Comment();
        c.authorId = authorId;
        c.postId = postId;
        c.content = content;
        c.status = status != null ? status : CommentStatus.ACTIVE;
        c.likeCount = 0; // 기본값 0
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

    public void increaseLikeCount(){
        this.likeCount += 1;
    }

    public void decreaseLikeCount(){
        if(this.likeCount > 0){
            this.likeCount -= 1;
        }
    }

    public void changeContent(String content) {
        this.content = content;
        this.editedAt = OffsetDateTime.now(); // 내용 수정 시각만 별도로 기록
    }


    public void changeLikeCount(int delta){
        this.likeCount += delta;
        if(this.likeCount < 0){
            this.likeCount = 0;
        }
    }
}
