package com.mandarin.backend.recommendation.repository;

import com.mandarin.backend.recommendation.entity.RecommendationActionLog;
import org.springframework.data.jpa.repository.JpaRepository;

public interface RecommendationActionLogRepository extends JpaRepository<RecommendationActionLog, Long> {
}
