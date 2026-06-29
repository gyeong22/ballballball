package com.mandarin.backend.balance.rag;

import com.mandarin.backend.kbo.entity.KboPlayer;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
@RequiredArgsConstructor
public class LangChainBalanceGameContextRetriever implements BalanceGameContextRetriever {

    private final BalanceGameRagService balanceGameRagService;

    @Override
    public BalanceGameRagContext retrieve(String team, String topic, int playerTopK, int questionTopK) {
        List<KboPlayer> players = balanceGameRagService.retrievePlayers(team, topic, playerTopK);
        List<String> similarQuestions = balanceGameRagService.findSimilarQuestions(topic, questionTopK);
        return new BalanceGameRagContext(players, similarQuestions);
    }
}
