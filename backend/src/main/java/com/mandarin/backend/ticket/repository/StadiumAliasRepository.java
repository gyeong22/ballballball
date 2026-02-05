package com.mandarin.backend.ticket.repository;

import com.mandarin.backend.ticket.entity.StadiumAlias;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface StadiumAliasRepository extends JpaRepository<StadiumAlias, Long> {

    @Query("""
    select sa.normalizedAlias as alias, s.name as name
    from StadiumAlias sa
    join sa.stadium s
  """)
    List<AliasPair> findAllAliasPairs();

    interface AliasPair {
        String getAlias(); // normalized_alias
        String getName();  // stadium.name
    }
}
