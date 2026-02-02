package com.mandarin.backend.news.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.news.dto.response.NewsListResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@Slf4j
@RequestMapping("/api/v1/news")
public class NewsController {



    @GetMapping
    public ResponseEntity<ApiResponse<NewsListResponse>> getNewsList(
            @RequestParam String teamCode,
            @RequestParam(defaultValue = "3") int size
    ){

        return ResponseEntity.ok(ApiResponse.success(NewsListResponse.builder()
                .teamCode(teamCode)
                .items(null)
                .build()));
    }
}
