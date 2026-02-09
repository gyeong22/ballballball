package com.mandarin.backend.balance.dto;

import com.mandarin.backend.balance.entity.BalanceGame;
import lombok.AllArgsConstructor;
import lombok.Getter;

import java.time.OffsetDateTime;

@Getter
@AllArgsConstructor
public class BalanceGameResponse {

    private Long postId;
    private String question;
    private String optionA;
    private String optionB;
    private long countA;
    private long countB;
    private String myChoice;
    private OffsetDateTime expiredAt;

    public static BalanceGameResponse of(BalanceGame game, long countA, long countB, String myChoice) {
        return new BalanceGameResponse(
                game.getPostId(),
                game.getQuestion(),
                game.getOptionA(),
                game.getOptionB(),
                countA,
                countB,
                myChoice,
                game.getExpiredAt()
        );
    }
}
