package com.mandarin.backend.indoor.repository;

import com.mandarin.backend.indoor.dto.common.IndoorLandmarkType;
import com.mandarin.backend.indoor.entity.IndoorLandmark;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface IndoorLandmarkRepository extends JpaRepository<IndoorLandmark, Long> {

    @Query(value = """
    select *
    from indoor_landmark l
    where l.map_id = :mapId
      and (
            (:includeImage = true and l.image_key is not null)
         or (:includeOcr   = true and l.image_key is null)
          )
      and (
            :q is null
            or l.canonical_text ilike concat('%', :q, '%')
            or exists (
                select 1
                from jsonb_array_elements_text(l.aliases) a
                where a ilike concat('%', :q, '%')
            )
          )
    order by l.priority desc, l.landmark_id asc
    limit :limit offset :offset
    """, nativeQuery = true)
    List<IndoorLandmark> findLandmarksNative(
            @Param("mapId") Long mapId,
            @Param("includeImage") boolean includeImage,
            @Param("includeOcr") boolean includeOcr,
            @Param("q") String q,
            @Param("limit") int limit,
            @Param("offset") int offset
    );

    @Query(value = """
    select
        l.landmark_id as landmarkId,
        l.map_id as mapId,
        l.canonical_text as canonicalText,
        l.aliases as aliases,
        l.x as x,
        l.y as y,
        l.priority as priority,
        l.image_key as imageKey,
        l.yaw_deg as yawDeg,
        greatest(
            similarity(l.canonical_text, :q),
            coalesce((
                select max(similarity(a, :q))
                from jsonb_array_elements_text(l.aliases) a
            ), 0)
        ) as similarity
    from indoor_landmark l
    where l.map_id = :mapId
      and l.image_key is null
    order by similarity desc, l.priority desc, l.landmark_id asc
    limit :limit
    """, nativeQuery = true)
    List<IndoorLandmarkSimilarityRepository> findLandmarksBySimilarity(
            @Param("mapId") Long mapId,
            @Param("q") String q,
            @Param("limit") int limit
    );



}
