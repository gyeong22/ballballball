package com.mandarin.backend.news.crawling.schedular;

import com.mandarin.backend.news.crawling.service.NewsCrawlingService;
import lombok.RequiredArgsConstructor;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class NewsCrawlingScheduler {

    private final NewsCrawlingService newsCrawlingService;

    @Scheduled(cron = "0 0 * * * *", zone = "Asia/Seoul")
    public void crawlHourly() {
        newsCrawlingService.crawlLatestKbaseball();
    }
}
