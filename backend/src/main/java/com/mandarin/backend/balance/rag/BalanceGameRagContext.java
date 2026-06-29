package com.mandarin.backend.balance.rag;

import com.mandarin.backend.kbo.entity.KboPlayer;

import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

public record BalanceGameRagContext(
        List<KboPlayer> players,
        List<String> similarQuestions
) {

    public Set<String> allowedPlayerNames() {
        return players.stream()
                .map(KboPlayer::getName)
                .collect(Collectors.toSet());
    }

    public boolean hasPlayers() {
        return players != null && !players.isEmpty();
    }
}
