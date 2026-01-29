package com.mandarin.backend.recommendation.repository;

import com.mandarin.backend.recommendation.dto.FeatureRow;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
@RequiredArgsConstructor
public class RecommendationJdbcRepository {
    public List<FeatureRow> findTopKFeatures(float[] userVec, int i) {

        return null;
    }
}
