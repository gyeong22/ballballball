package com.mandarin.backend.balance.entity;

import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@Entity
@Table(name = "balance_vote",
        uniqueConstraints = {
                @UniqueConstraint(
                        name = "ux_balance_vote_post_user",
                        columnNames = {"post_id", "user_id"}
                )
        })
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class BalanceVote {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "vote_id")
    private Long voteId;

    @Column(name = "post_id", nullable = false)
    private Long postId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "choice", length = 1)
    private String choice;

    @Column(name = "voted_at")
    private OffsetDateTime votedAt;

    @PrePersist
    public void prePersist() {
        if (this.votedAt == null) {
            this.votedAt = OffsetDateTime.now();
        }
    }

    public static BalanceVote of(Long postId, Long userId, String choice) {
        BalanceVote vote = new BalanceVote();
        vote.postId = postId;
        vote.userId = userId;
        vote.choice = choice;
        return vote;
    }
}
