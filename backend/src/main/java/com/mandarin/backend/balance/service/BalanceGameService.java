package com.mandarin.backend.balance.service;

import com.mandarin.backend.balance.dto.BalanceGameActiveResponse;
import com.mandarin.backend.balance.dto.BalanceVoteRequest;
import com.mandarin.backend.balance.dto.BalanceVoteResponse;

public interface BalanceGameService {

    void generateDailyGame();

    BalanceGameActiveResponse getActiveGames(Long userId);

    BalanceVoteResponse vote(Long userId, Long postId, BalanceVoteRequest request);

    BalanceGameActiveResponse getAllGames(Long userId);
}
