package com.mandarin.backend.news.service;

import com.mandarin.backend.news.dto.response.NewsItem;
import com.mandarin.backend.news.dto.response.NewsListResponse;
import com.mandarin.backend.news.entity.News;
import com.mandarin.backend.news.repository.NewsRepository;
import com.mandarin.backend.user.entity.Team;
import com.mandarin.backend.user.repository.TeamRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@Slf4j
public class NewsServiceImpl implements NewsService {

    private final NewsRepository newsRepository;
    private final TeamRepository teamRepository;

    public NewsServiceImpl(NewsRepository newsRepository, TeamRepository teamRepository) {
        this.newsRepository = newsRepository;
        this.teamRepository = teamRepository;
    }

    @Override
    public NewsListResponse getNewsList(int size) {
        // 3. 최신 뉴스 size개 조회
        Pageable pageable = PageRequest.of(
                0,
                size,
                Sort.by(
                        Sort.Order.desc("publishedAt"),
                        Sort.Order.desc("newsId")
                )
        );

        Page<News> page = newsRepository.findAll(pageable);
        List<News> newsList = page.getContent();

        List<NewsItem> items = newsList.stream()
                .map(n -> NewsItem.builder()
                        .newsId(n.getNewsId())
                        .title(n.getTitle())
                        .url(n.getUrl())
                        .imageUrl(n.getImageUrl())
                        .publishedAt(n.getPublishedAt())
                        .build())
                .toList();

        // 4. response 담아서 반환
        return NewsListResponse.builder()
                .items(items)
                .build();
    }
}
