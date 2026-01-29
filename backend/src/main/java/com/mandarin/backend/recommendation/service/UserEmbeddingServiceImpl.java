package com.mandarin.backend.recommendation.service;

import com.mandarin.backend.community.entity.ReactionType;
import com.mandarin.backend.recommendation.entity.UserEmbedding;
import com.mandarin.backend.recommendation.repository.*;
import com.mandarin.backend.recommendation.util.EmbeddingConstants;
import com.mandarin.backend.recommendation.util.VectorUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Slf4j
public class UserEmbeddingServiceImpl implements UserEmbeddingService {
    private final String modelName = "text-embedding-3-small";

//    private final UserEmbeddingRepository userEmbeddingRepository;
//    private final PostEmbeddingRepository postEmbeddingRepository;
//    private final CompanionProfileEmbeddingRepository companionProfileEmbeddingRepository;
//    private final CompanionContentEmbeddingRepository companionContentEmbeddingRepository;

    private final UserEmbeddingJdbcRepository userEmbeddingJdbcRepository;
    private final PostEmbeddingJdbcRepository postEmbeddingJdbcRepository;
    private final CompanionProfileEmbeddingJdbcRepository companionProfileEmbeddingJdbcRepository;
    private final CompanionContentEmbeddingJdbcRepository companionContentEmbeddingJdbcRepository;

    public UserEmbeddingServiceImpl(UserEmbeddingJdbcRepository userEmbeddingJdbcRepository, PostEmbeddingJdbcRepository postEmbeddingJdbcRepository, CompanionProfileEmbeddingJdbcRepository companionProfileEmbeddingJdbcRepository, CompanionContentEmbeddingJdbcRepository companionContentEmbeddingJdbcRepository) {
        this.userEmbeddingJdbcRepository = userEmbeddingJdbcRepository;
        this.postEmbeddingJdbcRepository = postEmbeddingJdbcRepository;
        this.companionProfileEmbeddingJdbcRepository = companionProfileEmbeddingJdbcRepository;
        this.companionContentEmbeddingJdbcRepository = companionContentEmbeddingJdbcRepository;
    }


    // 동행 신청(ema)
    @Transactional
    @Override
    public void updateByCompanionApply(Long userId, Long companionId) {
        float[] vector = companionProfileEmbeddingJdbcRepository.getAvgEmbedding(companionId);

        // 없으면 fallback => return
        if (vector == null || vector.length == 0) {
            vector = companionContentEmbeddingJdbcRepository.getEmbedding(companionId);
        }
        if (vector == null || vector.length == 0) return;

        // 차원 확인
        if(vector.length != EmbeddingConstants.DIM) {
            throw new IllegalStateException(
                    "임베딩 차원 불일치: " + vector.length
            );
        }

        // 있으면 get, 없으면 새로 만들기
        float[] uOld = userEmbeddingJdbcRepository.getEmbedding(userId);
        float[] uNew = VectorUtil.emaUpdate(uOld, vector, EmbeddingConstants.APPLY_ALPHA, +1);
        userEmbeddingJdbcRepository.upsertEmbedding(userId, uNew, modelName);

    }

    @Transactional
    @Override
    public void updateByCompanionReview(Long userId, Long companionId, int rating) {
        float[] vector = companionProfileEmbeddingJdbcRepository.getAvgEmbedding(companionId);

        // 없으면 fallback => return
        if (vector == null || vector.length == 0) {
            vector = companionContentEmbeddingJdbcRepository.getEmbedding(companionId);
        }
        if (vector == null || vector.length == 0) return;

        // 차원 확인
        if(vector.length != EmbeddingConstants.DIM) {
            throw new IllegalStateException(
                    "임베딩 차원 불일치: " + vector.length
            );
        }

        double weight = ratingToWeight(rating);
        if(weight == 0.0) return; // 0이면 업데이트할 필요 없음

        // 있으면 get, 없으면 새로 만들기
        float[] uOld = userEmbeddingJdbcRepository.getEmbedding(userId);
        float[] uNew = VectorUtil.weightedUpdate(uOld, vector, EmbeddingConstants.REVIEW_BETA, weight);
        userEmbeddingJdbcRepository.upsertEmbedding(userId, uNew, modelName);

    }

    private double ratingToWeight(int rating) {
        // 3 이하는 다 마이너스
        return switch (rating) {
            case 5 -> 2.0;
            case 4 -> 1.0;
            case 3 -> -0.5; // 0?
            case 2 -> -1.0;
            case 1 -> -2.0;
            default -> 0.0;  // 범위 밖이면 무시
        };
    }

    @Transactional
    @Override
    public void updateByPostReaction(Long userId, Long postId, ReactionType reactionType) {

        float[] vector = postEmbeddingJdbcRepository.getEmbedding(postId);

        // 없으면 return
        if (vector == null || vector.length == 0) return;

        // 차원 확인
        if (vector.length != EmbeddingConstants.DIM) {
            throw new IllegalStateException(
                    "임베딩 차원 불일치: " + vector.length
            );
        }

        // LIKE면 +1, 아니면 -1
        int sign = (reactionType == ReactionType.LIKE) ? +1 : -1;

        // 있으면 get, 없으면 새로 만들기
        float[] uOld = userEmbeddingJdbcRepository.getEmbedding(userId);
        float[] uNew = VectorUtil.emaUpdate(uOld, vector, EmbeddingConstants.POST_ALPHA, sign);
        userEmbeddingJdbcRepository.upsertEmbedding(userId, uNew, modelName);

    }

}
