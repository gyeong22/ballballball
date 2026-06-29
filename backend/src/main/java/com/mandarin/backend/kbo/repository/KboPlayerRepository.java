package com.mandarin.backend.kbo.repository;

import com.mandarin.backend.kbo.entity.KboPlayer;
import com.mandarin.backend.kbo.entity.KboPlayerStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface KboPlayerRepository extends JpaRepository<KboPlayer, Long> {

    List<KboPlayer> findByTeamAndStatusOrderByPositionAscNameAsc(String team, KboPlayerStatus status);

    boolean existsByNameAndTeamAndStatus(String name, String team, KboPlayerStatus status);
}
