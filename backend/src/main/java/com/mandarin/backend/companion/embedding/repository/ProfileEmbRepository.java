package com.mandarin.backend.companion.embedding.repository;

import com.mandarin.backend.companion.embedding.entity.CompanionProfileEmbedding;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProfileEmbRepository extends JpaRepository<CompanionProfileEmbedding, Long> {
    CompanionProfileEmbedding findByCompanionId(Long companionId);
}
