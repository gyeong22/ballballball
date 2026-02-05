package com.mandarin.backend.companion.embedding.service;

import com.mandarin.backend.common.ai.embedding.dto.EmbeddingResult;
import com.mandarin.backend.common.ai.embedding.service.EmbeddingService;
import com.mandarin.backend.companion.embedding.entity.CompanionContentEmbedding;
import com.mandarin.backend.companion.embedding.entity.CompanionProfileEmbedding;
import com.mandarin.backend.companion.embedding.repository.CompanionEmbeddingJdbcRepository;
import com.mandarin.backend.companion.embedding.repository.ContentEmbRepository;
import com.mandarin.backend.companion.embedding.repository.ProfileEmbRepository;
import com.mandarin.backend.recommendation.repository.CompanionContentEmbeddingJdbcRepository;
import com.mandarin.backend.recommendation.repository.CompanionContentEmbeddingRepository;
import com.mandarin.backend.recommendation.repository.UserEmbeddingJdbcRepository;
import com.mandarin.backend.recommendation.util.VectorUtil;
import com.pgvector.PGvector;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.security.NoSuchAlgorithmException;
import java.time.OffsetDateTime;
import java.util.Optional;

@Slf4j
@Service
@RequiredArgsConstructor
public class CompanionEmbServiceImpl implements CompanionEmbService{

    private final ContentEmbRepository contentEmbRepository;
    private final ProfileEmbRepository profileEmbRepository;

    private final EmbeddingService embeddingService;
    private final CompanionEmbeddingJdbcRepository jdbcRepository;
    private final UserEmbeddingJdbcRepository userEmbeddingJdbcRepository;
    private final CompanionContentEmbeddingJdbcRepository companionContentEmbeddingJdbcRepository;


    @Override
    public void createContentEmb(Long companionId, String text) {

        try{
            EmbeddingResult result = embeddingService.embed(text);
            CompanionContentEmbedding contentEmbedding =
                    CompanionContentEmbedding.builder()
                            .companionId(companionId)
                            .embeddingModel(result.embeddingModel())
                            .createdAt(OffsetDateTime.now())
                            .updatedAt(OffsetDateTime.now())
                            .contentHash(result.contentHash())
                            .build();

            contentEmbRepository.save(contentEmbedding);

            jdbcRepository.updateContentEmbedding(companionId, result.embedding());


        }catch (NoSuchAlgorithmException e){
            log.error("create content embedding error: {}", e.getMessage());
        }
    }


    @Transactional
    @Override
    public void updateContentEmb(Long companionId, String text) {

        CompanionContentEmbedding emb = contentEmbRepository.findByCompanionId(companionId)
                .orElseThrow(() -> new IllegalStateException("임베딩 row가 없습니다. companionId=" + companionId));

        EmbeddingResult result;
        try {
            result = embeddingService.embed(text);
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalArgumentException("임베딩 생성 실패 (NoSuchAlgorithmException)", e);
        }

        jdbcRepository.updateContentEmbedding(companionId, result.embedding());
        emb.updateContent(result);
    }



    @Override
    public void createProfileEmb(Long companionId, Long userId, int count, String ver) {

        float[] userVec = userEmbeddingJdbcRepository.getEmbedding(userId);

        CompanionProfileEmbedding profileEmbedding =
                CompanionProfileEmbedding.builder()
                        .companionId(companionId)
                        .embeddingModel("text-embedding-3-small")
                        .companionAvgEmbeddingCount(count)
                        .updatedAt(OffsetDateTime.now())
                        .recipeVersion(ver)
                        .build();

        profileEmbRepository.save(profileEmbedding);

        if (userVec == null) {
            log.warn("user embedding not found. userId={}, skipping profile embedding vector update", userId);
            return;
        }

        jdbcRepository.updateProfileEmbedding(companionId, VectorUtil.l2Normalize(userVec));
    }


    @Transactional
    @Override
    public void updateProfileEmbOnJoin(Long companionId, Long userId, int count, String ver) {

        CompanionProfileEmbedding profileEmbedding =
                profileEmbRepository.findByCompanionId(companionId)
                        .orElseThrow(() ->
                                new IllegalStateException("프로필 임베딩 row 없음. companionId=" + companionId));


        float [] avg_old = companionContentEmbeddingJdbcRepository.getEmbedding(companionId);

        float [] user_vec = userEmbeddingJdbcRepository.getEmbedding(userId);



        jdbcRepository.updateProfileEmbedding(companionId, averageAppend(avg_old, count, user_vec));
        profileEmbedding.updateProfile(count, ver);
    }

    public static float[] averageAppend(
            float[] avgOld,
            long count,
            float[] userVec
    ) {
        int dim = userVec.length;
        float[] avgNew = new float[dim];

        if (count == 0) {
            // 첫 참가자
            System.arraycopy(userVec, 0, avgNew, 0, dim);
            return VectorUtil.l2Normalize(avgNew);
        }

        float inv = 1.0f / (count + 1);

        for (int i = 0; i < dim; i++) {
            avgNew[i] = (avgOld[i] * count + userVec[i]) * inv;
        }

        return VectorUtil.l2Normalize(avgNew);
    }

    public static float[] averageRemove(
            float[] avgCur,
            long count,
            float[] userVec
    ) {
        int dim = avgCur != null ? avgCur.length : userVec.length;

        if (count <= 1) {
            // 마지막 유저가 나간 경우
            return new float[dim]; // 근데 이런 일은 없긴 해요
        }

        float[] avgNew = new float[dim];

        float inv = 1.0f / (count - 1);

        for (int i = 0; i < dim; i++) {
            avgNew[i] = (avgCur[i] * count - userVec[i]) * inv;
        }

        return VectorUtil.l2Normalize(avgNew);
    }


    @Override
    public String contentTemplate(String title, String content, String[] tags) {

        StringBuilder sb = new StringBuilder();

        sb.append("[MEETING_PROFILE]\n")
                .append("모임 제목: ").append(title).append("\n")
                .append("소개: ").append(content);

        if (tags != null && tags.length > 0) {
            sb.append("\n태그: ");

            for (int i = 0; i < tags.length; i++) {
                sb.append(tags[i]);
                if (i < tags.length - 1) {
                    sb.append(", ");
                }
            }
        }

        return sb.toString();
    }
    @Transactional
    @Override
    public void updateProfileEmbOnLeave(Long companionId, Long userId, int count, String ver) {
        CompanionProfileEmbedding profileEmbedding =
                profileEmbRepository.findByCompanionId(companionId)
                        .orElseThrow(() ->
                                new IllegalStateException("프로필 임베딩 row 없음. companionId=" + companionId));


        float [] avg_old = companionContentEmbeddingJdbcRepository.getEmbedding(companionId);

        float [] user_vec = userEmbeddingJdbcRepository.getEmbedding(userId);



        jdbcRepository.updateProfileEmbedding(companionId, averageRemove(avg_old, count, user_vec));
        profileEmbedding.updateProfile(count, ver);
    }
}
