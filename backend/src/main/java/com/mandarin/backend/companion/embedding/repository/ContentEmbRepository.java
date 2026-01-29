package com.mandarin.backend.companion.embedding.repository;


import com.mandarin.backend.companion.embedding.entity.CompanionContentEmbedding;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ContentEmbRepository extends JpaRepository<CompanionContentEmbedding, Long> {

    CompanionContentEmbedding findByCompanionId(Long companionId);
}
