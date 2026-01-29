package com.mandarin.backend.community.entity;


import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(name = "post_media")
public class PostMedia extends BaseEntity {


    // ERD: post_id NOT NULL
    @Column(name = "post_id", nullable = false)
    private Long postId;

    // ERD: media_type VARCHAR(20) NOT NULL
    @Column(name = "media_type", nullable = false, length = 20)
    @Enumerated(EnumType.STRING)
    private PostMediaType mediaType; // 예: "IMAGE"

    // ERD: media_key VARCHAR NOT NULL
    @Column(name = "media_key", nullable = false)
    private String mediaKey;  // S3 object_key

    public static PostMedia of(Long postId, PostMediaType mediaType, String mediaKey) {
        PostMedia m = new PostMedia();
        m.postId = postId;
        m.mediaType = mediaType;
        m.mediaKey = mediaKey;
        return m;
    }
}
