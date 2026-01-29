package com.mandarin.backend.user.embedding.repository;

import com.mandarin.backend.recommendation.entity.UserEmbedding;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserEmbRepository extends JpaRepository<UserEmbedding, Long> {

}
