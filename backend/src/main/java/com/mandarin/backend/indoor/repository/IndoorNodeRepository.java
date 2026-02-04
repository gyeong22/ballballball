package com.mandarin.backend.indoor.repository;

import com.mandarin.backend.indoor.entity.IndoorNode;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface IndoorNodeRepository extends JpaRepository<IndoorNode, Long> {
    List<IndoorNode> findByMapId(Long mapId);

    @Query(value = """
            select *
            from indoor_node
            where map_id = :mapId
            order by (x - :x) * (x - :x) + (y - :y) * (y - :y)
            limit 1
            """, nativeQuery = true)
    Optional<IndoorNode> findNearestNode(@Param("mapId") Long mapId,
                                         @Param("x") Double x,
                                         @Param("y") Double y);
}
