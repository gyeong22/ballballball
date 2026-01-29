package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.PostMediaType;
import lombok.Getter;

@Getter
public final class PostMediaResponse {
    private final Long mediaId;
    private final PostMediaType type; // TODO: 미디어 타입 추후 ENUM 추가 , 일단 사진만이니까 String
    private final String url;

    private PostMediaResponse(Long mediaId, PostMediaType type, String url) {
        this.mediaId = mediaId;
        this.type = type;
        this.url = url;
    }

    public static PostMediaResponse of(Long mediaId, PostMediaType type, String url) {
        return new PostMediaResponse(mediaId, type, url);
    }
}

