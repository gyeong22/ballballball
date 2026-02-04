package com.mandarin.backend.balance.entity;

import com.mandarin.backend.community.entity.Post;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@Entity
@Table(name = "balance_game")
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class BalanceGame {

    @Id
    @Column(name = "post_id")
    private Long postId;

    @OneToOne(fetch = FetchType.LAZY)
    @MapsId
    @JoinColumn(name = "post_id")
    private Post post;

    @Column(name = "question", nullable = false, columnDefinition = "TEXT")
    private String question;

    @Column(name = "option_a", nullable = false, columnDefinition = "TEXT")
    private String optionA;

    @Column(name = "option_b", nullable = false, columnDefinition = "TEXT")
    private String optionB;

    @Column(name = "expired_at")
    private OffsetDateTime expiredAt;

    public static BalanceGame of(Post post, String question, String optionA, String optionB, OffsetDateTime expiredAt) {
        BalanceGame game = new BalanceGame();
        game.post = post;
        game.question = question;
        game.optionA = optionA;
        game.optionB = optionB;
        game.expiredAt = expiredAt;
        return game;
    }

    public void expire() {
        this.expiredAt = OffsetDateTime.now();
    }
}
