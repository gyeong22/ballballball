package com.mandarin.backend.balance.repository;

import com.mandarin.backend.balance.entity.BalanceVote;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface BalanceVoteRepository extends JpaRepository<BalanceVote, Long> {

    Optional<BalanceVote> findByPostIdAndUserId(Long postId, Long userId);

    boolean existsByPostIdAndUserId(Long postId, Long userId);

    @Query("SELECT v.choice, COUNT(v) FROM BalanceVote v WHERE v.postId = :postId GROUP BY v.choice")
    List<Object[]> countByPostIdGroupByChoice(@Param("postId") Long postId);

    @Query("SELECT v.userId FROM BalanceVote v WHERE v.postId = :postId")
    List<Long> findUserIdsByPostId(@Param("postId") Long postId);
}
