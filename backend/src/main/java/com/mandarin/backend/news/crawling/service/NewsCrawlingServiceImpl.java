package com.mandarin.backend.news.crawling.service;

import com.mandarin.backend.news.crawling.client.NaverNewsClient;
import com.mandarin.backend.news.crawling.dto.NaverNewsSearchResponse;
import com.mandarin.backend.news.crawling.util.OgImageExtractor;
import com.mandarin.backend.news.repository.NewsRepository;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringEscapeUtils;
import org.springframework.stereotype.Service;

import java.time.OffsetDateTime;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;

@Service
@Slf4j
public class NewsCrawlingServiceImpl implements NewsCrawlingService {

    private final NaverNewsClient naverNewsClient;
    private final NewsRepository newsRepository;
    private final OgImageExtractor ogImageExtractor;

    // 네이버 기준 시간 바꿔주기
    private static final DateTimeFormatter NAVER_PUBDATE = DateTimeFormatter.RFC_1123_DATE_TIME;

    public NewsCrawlingServiceImpl (NaverNewsClient naverNewsClient, NewsRepository newsRepository, OgImageExtractor ogImageExtractor){
        this.naverNewsClient = naverNewsClient;
        this.newsRepository = newsRepository;
        this.ogImageExtractor = ogImageExtractor;
    }

    @Override
    public void crawlLatestKbaseball() {
        String query = "프로야구";

        // 검색하기
        NaverNewsSearchResponse res = naverNewsClient.search(query);

        if(res == null || res.items() == null) return; // 검색 결과 없음

        for(NaverNewsSearchResponse.Item item : res.items()) {
            String link = item.link();
            // url에 kbaseball 없으면 야구 기사 X
            if(!isKbaseball(link)) continue;

            String title = stripHtml(item.title());
            String summary = stripHtml(item.description());
            OffsetDateTime publishedAt = parseDate(item.pubDate());

            // 사진 찾으러 갑니다~
            String imageUrl = ogImageExtractor.extract(link);

            newsRepository.upsert(
                    link,
                    title,
                    summary,
                    null, // content
                    imageUrl, // img url
                    publishedAt
            );

        }

    }

    private String stripHtml(String s) {
        if(s == null) return null;
        String noTag = s.replaceAll("<[^>]*>", "");
        return StringEscapeUtils.unescapeHtml4(noTag);
    }

    private boolean isKbaseball(String link) {
        return link != null && link.contains("kbaseball");
    }

    private OffsetDateTime parseDate(String pubDate) {
        if (pubDate == null || pubDate.isBlank()) return null;
        try {
            ZonedDateTime zdt =
                    ZonedDateTime.parse(pubDate, NAVER_PUBDATE);
            return zdt.toOffsetDateTime();
        } catch (Exception e) {
            return null;
        }
    }
}
