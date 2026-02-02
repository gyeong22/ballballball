package com.mandarin.backend.news.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class NewsItem {
    private Long newsId;
    private String title;
    private String url;            // m.sports.naver.com/kbaseball/...
    private String imageUrl;       // nullable
    private OffsetDateTime publishedAt; // nullable
}