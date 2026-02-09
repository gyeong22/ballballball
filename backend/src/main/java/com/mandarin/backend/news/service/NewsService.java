package com.mandarin.backend.news.service;

import com.mandarin.backend.news.dto.response.NewsListResponse;

public interface NewsService {
    NewsListResponse getNewsList(int size);
}
