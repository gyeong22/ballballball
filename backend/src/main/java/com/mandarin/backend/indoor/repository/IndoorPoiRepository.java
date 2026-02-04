package com.mandarin.backend.indoor.repository;

import com.mandarin.backend.indoor.entity.IndoorPoi;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface IndoorPoiRepository extends JpaRepository<IndoorPoi, Long> {
    List<IndoorPoi> findByMapId(Long mapId);

    List<IndoorPoi> findByMapIdAndCategory(Long mapId, String category);
}
