package com.mandarin.backend.community.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import com.mandarin.backend.common.entity.BaseTimeEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(name = "post_stats")
public class PostStats extends BaseTimeEntity { // 1:1 구조라 pk 공유

    // ERD: post_id 가 PK
    @Id
    @Column(name = "post_id")
    private Long postId;

    @OneToOne(fetch = FetchType.LAZY, optional = false)
    @MapsId
    @JoinColumn(name = "post_id")
    private Post post;

    @Column(name = "view_count", nullable = false)
    private int viewCount;

    @Column(name = "like_count", nullable = false)
    private int likeCount;

    @Column(name = "comment_count", nullable = false)
    private int commentCount;

    public static PostStats of(Post post) {
        PostStats s = new PostStats();
        s.post = post;
        s.viewCount = 0;
        s.likeCount = 0;
        s.commentCount = 0;
        return s;
    }

    public void changeLikeCount(int delta) {
        this.likeCount += delta;
        if (this.likeCount < 0) this.likeCount = 0;
    }

    public void changeCommentCount(int delta) {
        this.commentCount += delta;
        if (this.commentCount < 0) this.commentCount = 0;
    }

    public void incrementView() {
        this.viewCount += 1;
    }
}
