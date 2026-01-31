package com.mandarin.backend.community.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(name = "post") // 실제 테이블명이 "Post"면 "Post"로 바꿔줘
public class Post extends BaseEntity {


    @Column(name="author_id", nullable = false)
    private Long authorId;

    // categoryId == board_id
    @ManyToOne(fetch = FetchType.EAGER, optional = false)
    @JoinColumn(name = "board_id", nullable = false)
    private Category category;

    @Column(nullable = false, columnDefinition = "text")
    private String title;

    @Column(nullable = false, columnDefinition = "text")
    private String content;

    @Column(name = "status", length = 20)
    @Enumerated(EnumType.STRING)
    private PostStatus status;

    // 맵핑
    @OneToOne(mappedBy = "post", fetch = FetchType.LAZY, cascade = CascadeType.ALL, orphanRemoval = true)
    private PostStats stats;

    public static Post of(Long authorId, Category category, String title, String content, PostStatus status) {
        Post p = new Post();
        p.authorId = authorId;
        p.category = category;
        p.title = title;
        p.content = content;
        p.status = status != null ? status : PostStatus.ACTIVE;
        p.stats = PostStats.of(p);
        return p;
    }

    public void update(String title, String content, Category category, PostStatus status) {
        if (title != null) this.title = title;
        if (content != null) this.content = content;
        if (category != null) this.category = category;
        if (status != null) this.status = status;
    }

    public void activate() {
        this.status = PostStatus.ACTIVE;
    }

    public void hide() {
        this.status = PostStatus.HIDDEN;
    }

    public void markDeleted() {
        this.status = PostStatus.DELETED;
    }
}
