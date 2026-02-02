package com.mandarin.backend.news.crawling.client;

import com.mandarin.backend.news.crawling.dto.NaverNewsSearchResponse;
import com.mandarin.backend.oauth.config.NaverOAuthProperties;
import lombok.RequiredArgsConstructor;
import lombok.Value;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.util.UriComponentsBuilder;

@Component
@RequiredArgsConstructor
@Slf4j
public class NaverNewsClient {

    private final RestTemplate restTemplate;
    private final NaverOAuthProperties naverOAuthProperties;

    private static final int DISPLAY = 50;
    private static final int START = 1;
    private static final String SORT = "date";


    public NaverNewsSearchResponse search(String query) {

        String url = UriComponentsBuilder
                .fromHttpUrl("https://openapi.naver.com/v1/search/news.json")
                .queryParam("query", query)
                .queryParam("display", DISPLAY)
                .queryParam("start", START)
                .queryParam("sort", SORT)
                .build()
                .toUriString();

        HttpHeaders headers = new HttpHeaders();
        headers.set("X-Naver-Client-Id", naverOAuthProperties.getClientId());
        headers.set("X-Naver-Client-Secret", naverOAuthProperties.getClientSecret());

        HttpEntity<Void> entity = new HttpEntity<>(headers);

        ResponseEntity<NaverNewsSearchResponse> res =
                restTemplate.exchange(url, HttpMethod.GET, entity, NaverNewsSearchResponse.class);

        return res.getBody();
    }
}
