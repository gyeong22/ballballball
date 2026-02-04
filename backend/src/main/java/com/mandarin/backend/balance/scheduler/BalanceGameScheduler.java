package com.mandarin.backend.balance.scheduler;

import com.mandarin.backend.balance.service.BalanceGameService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Slf4j
@Component
@RequiredArgsConstructor
public class BalanceGameScheduler {

    private final BalanceGameService balanceGameService;

    @Scheduled(cron = "0 0 0 * * *", zone = "Asia/Seoul")
    public void generateDailyBalanceGame() {
        log.info("[BALANCE-GAME] Daily generation started");
        try {
            balanceGameService.generateDailyGame();
        } catch (Exception e) {
            log.error("[BALANCE-GAME] Daily generation failed", e);
        }
        log.info("[BALANCE-GAME] Daily generation completed");
    }
}
