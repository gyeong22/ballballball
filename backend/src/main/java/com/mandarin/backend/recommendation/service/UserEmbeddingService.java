package com.mandarin.backend.recommendation.service;

import com.mandarin.backend.community.entity.ReactionType;

public interface UserEmbeddingService {
    // 동행 신청 → 유저 프로필 벡터 EMA 업데이트
    // 동행 후기(별점) → 유저 프로필 벡터 weighted 업데이트
    // 게시글 좋아요/싫어요 → 유저 프로필 벡터 EMA(+/-) 업데이트
    void updateByCompanionApply(Long userId, Long companionId);

    void updateByCompanionReview(Long userId, Long companionId, int rating);

    void updateByPostReaction(Long userId, Long postId, ReactionType reactionType);

}
