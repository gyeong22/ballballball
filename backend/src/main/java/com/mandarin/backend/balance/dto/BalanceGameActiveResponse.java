package com.mandarin.backend.balance.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

import java.util.List;

@Getter
@AllArgsConstructor
public class BalanceGameActiveResponse {

    private List<BalanceGameResponse> games;

    public static BalanceGameActiveResponse of(List<BalanceGameResponse> games) {
        return new BalanceGameActiveResponse(games);
    }
}
