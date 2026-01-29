package com.mandarin.backend.recommendation.repository;

import com.mandarin.backend.recommendation.entity.UserEmbedding;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import jakarta.persistence.LockModeType;
import java.util.Optional;

public interface UserEmbeddingRepository extends JpaRepository<UserEmbedding, Long> {

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("select u from UserEmbedding u where u.userId = :userId")
    Optional<UserEmbedding> findByIdForUpdate(@Param("userId") Long userId);
}
