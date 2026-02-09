package com.mandarin.backend.news.dto.response;

import lombok.*;

import java.time.OffsetDateTime;
import java.util.List;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class NewsListResponse {
    private List<NewsItem> items;
}
