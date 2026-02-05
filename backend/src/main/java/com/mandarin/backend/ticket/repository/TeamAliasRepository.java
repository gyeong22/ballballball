package com.mandarin.backend.ticket.repository;

import com.mandarin.backend.ticket.entity.TeamAlias;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface TeamAliasRepository extends JpaRepository<TeamAlias, Long> {

    @Query("""
    select ta.normalizedAlias as alias, t.code as code
    from TeamAlias ta
    join ta.team t
  """)
    List<AliasPair> findAllAliasPairs();

    interface AliasPair {
        String getAlias(); // normalized_alias
        String getCode();  // team.code
    }
}

