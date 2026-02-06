package com.mandarin.backend.companion.repository;

import com.mandarin.backend.companion.entity.CompanionReview;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface CompanionReviewRepository extends JpaRepository<CompanionReview, Long> {

    boolean existsByCompanionIdAndReviewerIdAndRevieweeId(Long companionId, Long reviewerId, Long revieweeId);

    List<CompanionReview> findAllByCompanionId(Long companionId);

    List<CompanionReview> findAllByRevieweeId(Long revieweeId);
}
