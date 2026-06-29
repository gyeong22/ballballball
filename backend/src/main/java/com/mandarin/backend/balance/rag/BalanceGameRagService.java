package com.mandarin.backend.balance.rag;

import com.mandarin.backend.balance.entity.BalanceGame;
import com.mandarin.backend.kbo.entity.KboPlayer;

import java.util.List;

public interface BalanceGameRagService {

    List<KboPlayer> retrievePlayers(String team, String topic, int topK);

    List<String> findSimilarQuestions(String topic, int topK);

    void saveGameEmbedding(BalanceGame game);
}
