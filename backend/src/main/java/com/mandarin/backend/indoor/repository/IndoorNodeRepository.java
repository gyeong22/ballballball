package com.mandarin.backend.indoor.repository;

import com.mandarin.backend.indoor.entity.IndoorNode;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface IndoorNodeRepository extends JpaRepository<IndoorNode, Long> {
    List<IndoorNode> findByMapId(Long mapId);
}
