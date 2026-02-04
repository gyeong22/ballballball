package com.mandarin.backend.indoor.repository;

import com.mandarin.backend.indoor.entity.IndoorEdge;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface IndoorEdgeRepository extends JpaRepository<IndoorEdge, Long> {
    List<IndoorEdge> findByMapId(Long mapId);
}
