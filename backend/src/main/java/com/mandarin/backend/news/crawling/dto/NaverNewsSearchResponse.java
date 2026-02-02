package com.mandarin.backend.news.crawling.dto;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import java.util.List;

@JsonIgnoreProperties(ignoreUnknown = true)
public record NaverNewsSearchResponse(
        String lastBuildDate,
        int total,
        int start,
        int display,
        List<Item> items
) {
    @JsonIgnoreProperties(ignoreUnknown = true)
    public record Item(
            String title,
            String originallink,
            String link,
            String description,
            String pubDate
    ) {}
}