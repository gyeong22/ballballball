package com.mandarin.backend.user.repository;

import com.mandarin.backend.user.entity.Team;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface TeamRepository extends JpaRepository<Team, Long> {
    List<Team> findByOrderByTeamIdAsc();
}
