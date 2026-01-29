package com.mandarin.backend.companion.embedding.service;

import com.mandarin.backend.common.ai.embedding.dto.EmbeddingResult;
import com.mandarin.backend.common.ai.embedding.service.EmbeddingService;
import com.mandarin.backend.companion.embedding.entity.CompanionContentEmbedding;
import com.mandarin.backend.companion.embedding.entity.CompanionProfileEmbedding;
import com.mandarin.backend.companion.embedding.repository.ContentEmbRepository;
import com.mandarin.backend.companion.embedding.repository.ProfileEmbRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.security.NoSuchAlgorithmException;
import java.time.OffsetDateTime;

@Slf4j
@Service
@RequiredArgsConstructor
public class CompanionEmbServiceImpl implements CompanionEmbService{

    private final ContentEmbRepository contentEmbRepository;
    private final ProfileEmbRepository profileEmbRepository;

    private final EmbeddingService embeddingService;


    @Override
    public void createContentEmb(Long companionId, String text) {

        try{

            EmbeddingResult result = embeddingService.embed(text);
            CompanionContentEmbedding contentEmbedding =
                    CompanionContentEmbedding.builder()
                            .companionId(companionId)
                            .embedding(result.embedding())
                            .embeddingModel(result.embeddingModel())
                            .createdAt(OffsetDateTime.now())
                            .updatedAt(OffsetDateTime.now())
                            .contentHash(result.contentHash())
                            .build();

            contentEmbRepository.save(contentEmbedding);

        }catch (NoSuchAlgorithmException e){
            log.error("create content embedding error: {}", e.getMessage());
        }
    }

    @Override
    public void updateContentEmb(Long companionId, String text) {

        try{
            EmbeddingResult result = embeddingService.embed(text);
            CompanionContentEmbedding contentEmbedding = contentEmbRepository.findByCompanionId(companionId);

            contentEmbedding.updateContent(result);

        }catch (NoSuchAlgorithmException e){
            log.error("update content embedding error: {}", e.getMessage());
        }
    }

    @Override
    public void createProfileEmb(Long companionId, String text, int count, String ver) {
        try{
            EmbeddingResult result = embeddingService.embed(text);
            CompanionProfileEmbedding profileEmbedding =
                    CompanionProfileEmbedding.builder()
                            .companionId(companionId)
                            .companionAvgEmbedding(result.embedding())
                            .embeddingModel(result.embeddingModel())
                            .companionAvgEmbeddingCount(count)
                            .updatedAt(OffsetDateTime.now())
                            .recipeVersion(ver)
                            .build();


            profileEmbRepository.save(profileEmbedding);

        }catch (NoSuchAlgorithmException e){
            log.error("create content embedding error: {}", e.getMessage());
        }
    }

    @Override
    public void updateProfileEmb(Long companionId, String text) {

        try{
            EmbeddingResult result = embeddingService.embed(text);
            CompanionProfileEmbedding profileEmbedding = profileEmbRepository.findByCompanionId(companionId);

//            profileEmbedding.updateProfile(result,);

        }catch (NoSuchAlgorithmException e){
            log.error("update content embedding error: {}", e.getMessage());
        }
    }
}
