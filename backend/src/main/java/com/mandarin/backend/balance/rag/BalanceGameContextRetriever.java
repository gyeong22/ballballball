package com.mandarin.backend.balance.rag;

public interface BalanceGameContextRetriever {

    BalanceGameRagContext retrieve(String team, String topic, int playerTopK, int questionTopK);
}
