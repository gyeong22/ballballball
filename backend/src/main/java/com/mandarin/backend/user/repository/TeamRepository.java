package com.mandarin.backend.user.repository;

import com.mandarin.backend.user.entity.Team;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface TeamRepository extends JpaRepository<Team, Long> {
    List<Team> findByOrderByTeamIdAsc();

    Optional<Team> findByCode(String code);

}
