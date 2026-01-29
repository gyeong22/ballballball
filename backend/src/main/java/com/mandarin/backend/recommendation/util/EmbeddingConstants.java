package com.mandarin.backend.recommendation.util;

public final class EmbeddingConstants {
    private EmbeddingConstants() {}

    public static final int DIM = 1536;

    public static final double POST_ALPHA = 0.05;     // 좋아요/싫어요 EMA
    public static final double APPLY_ALPHA = 0.08;    // 동행 신청 EMA
    public static final double REVIEW_BETA = 0.10;    // 후기 가중 업데이트
}
