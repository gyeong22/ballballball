package com.mandarin.backend.indoor.repository;

import com.mandarin.backend.indoor.entity.IndoorMap;
import com.mandarin.backend.indoor.entity.IndoorPoi;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface IndoorMapRepository extends JpaRepository<IndoorMap, Long> {
    boolean existsByMapId(Long mapId);
}
