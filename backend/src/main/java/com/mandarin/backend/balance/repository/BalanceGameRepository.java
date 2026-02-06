package com.mandarin.backend.balance.repository;

import com.mandarin.backend.balance.entity.BalanceGame;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface BalanceGameRepository extends JpaRepository<BalanceGame, Long> {

    @Query("SELECT g FROM BalanceGame g JOIN FETCH g.post WHERE g.expiredAt > CURRENT_TIMESTAMP ORDER BY g.post.createdAt DESC")
    List<BalanceGame> findActiveGames();

    @Query("SELECT g FROM BalanceGame g JOIN FETCH g.post ORDER BY g.post.createdAt DESC")
    List<BalanceGame> findRecentGames();
}
