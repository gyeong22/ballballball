package com.mandarin.backend.news.crawling.schedular;

import com.mandarin.backend.news.crawling.service.NewsCrawlingService;
import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
@Slf4j
public class NewsCrawlingScheduler {

    private final NewsCrawlingService newsCrawlingService;

//    @PostConstruct
    public void init() {
        log.info("서버 시작 - 뉴스 크롤링 실행");
        newsCrawlingService.crawlLatestKbaseball();
    }

    @Scheduled(cron = "0 0 * * * *", zone = "Asia/Seoul")
    public void crawlHourly() {
        newsCrawlingService.crawlLatestKbaseball();
    }
}
