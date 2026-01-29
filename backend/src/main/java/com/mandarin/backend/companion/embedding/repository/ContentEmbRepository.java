package com.mandarin.backend.companion.embedding.repository;


import com.mandarin.backend.companion.embedding.entity.CompanionContentEmbedding;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface ContentEmbRepository extends JpaRepository<CompanionContentEmbedding, Long> {

    Optional<CompanionContentEmbedding> findByCompanionId(Long companionId);

}
