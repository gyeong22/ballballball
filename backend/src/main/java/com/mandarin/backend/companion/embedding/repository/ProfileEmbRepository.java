package com.mandarin.backend.companion.embedding.repository;

import com.mandarin.backend.companion.embedding.entity.CompanionProfileEmbedding;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface ProfileEmbRepository extends JpaRepository<CompanionProfileEmbedding, Long> {
    Optional<CompanionProfileEmbedding> findByCompanionId(Long companionId);
}
