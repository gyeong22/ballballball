package com.mandarin.backend.news.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.news.crawling.service.NewsCrawlingService;
import com.mandarin.backend.news.dto.response.NewsItem;
import com.mandarin.backend.news.dto.response.NewsListResponse;
import com.mandarin.backend.news.service.NewsService;
import com.mandarin.backend.news.service.NewsServiceImpl;
import com.sun.jdi.request.InvalidRequestStateException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import software.amazon.awssdk.services.s3.model.InvalidRequestException;

import java.util.List;

@RestController
@Slf4j
@RequestMapping("/api/v1/news")
public class NewsController {

    private final NewsService newsService;
    private final NewsCrawlingService newsCrawlingService;

    public NewsController(NewsService newsService, NewsCrawlingService newsCrawlingService) {
        this.newsService = newsService;
        this.newsCrawlingService = newsCrawlingService;
    }

    @GetMapping
    public ResponseEntity<ApiResponse<NewsListResponse>> getNewsList(
            @RequestParam(defaultValue = "3") int size
    ) {
        if (size <= 0 || size > 50) {
            throw new InvalidRequestStateException("size는 1~50 사이여야 합니다.");
        }

        return ResponseEntity.ok(ApiResponse.success(newsService.getNewsList(size)));
    }

    @GetMapping("/crawling")
    public ResponseEntity<ApiResponse<?>> crawling() {
        newsCrawlingService.crawlLatestKbaseball();
        return ResponseEntity.ok(ApiResponse.success("success", null));
    }
}