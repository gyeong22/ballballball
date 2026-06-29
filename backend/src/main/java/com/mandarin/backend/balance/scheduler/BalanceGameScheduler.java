package com.mandarin.backend.balance.scheduler;

import com.mandarin.backend.balance.service.BalanceGameService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Slf4j
@Component
@RequiredArgsConstructor
@ConditionalOnProperty(name = "balance-game.scheduler.enabled", havingValue = "true", matchIfMissing = true)
public class BalanceGameScheduler {

    private final BalanceGameService balanceGameService;

    @Scheduled(
            cron = "${balance-game.generation-cron:0 0 0 * * *}",
            zone = "${balance-game.generation-zone:Asia/Seoul}"
    )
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
