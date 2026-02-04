package com.mandarin.backend.balance.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class BalanceVoteResponse {

    private Long postId;
    private String choice;
    private long countA;
    private long countB;
}
