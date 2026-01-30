package com.mandarin.backend;

import com.mandarin.backend.companion.dto.CompanionViewResponse;
import com.mandarin.backend.companion.entity.CompanionStatus;
import com.mandarin.backend.companion.repository.CompanionRepository;
import com.mandarin.backend.recommendation.client.MlScoringClient;
import com.mandarin.backend.recommendation.dto.*;
import com.mandarin.backend.recommendation.repository.RecommendationJdbcRepository;
import com.mandarin.backend.recommendation.repository.UserEmbeddingJdbcRepository;
import com.mandarin.backend.recommendation.service.RecommendationServiceImpl;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.*;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.OffsetDateTime;
import java.util.*;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@Slf4j
class RecommendationServiceImplTest {

    @Mock private UserEmbeddingJdbcRepository userEmbeddingJdbcRepository;
    @Mock private RecommendationJdbcRepository recommendationJdbcRepository;
    @Mock private MlScoringClient mlScoringClient;
    @Mock private CompanionRepository companionRepository;

    @InjectMocks private RecommendationServiceImpl recommendationService;

    @Test
    void getRecommendations_shouldSortByLgbmScore_andPreserveOrderInResponse() {
        // given
        UUID sessionId = UUID.randomUUID();
        long userId = 10L;

        CompanionRecommendationRequest req = CompanionRecommendationRequest.builder()
                .sessionId(sessionId)
                .size(2)
                .algo("lgbm") // 사용 안 하면 상관 없음
                .build();

        float[] userVec = new float[]{0.1f, 0.2f}; // dim은 테스트에서는 의미 없음(어차피 jdbc mock)
        when(userEmbeddingJdbcRepository.getEmbedding(userId)).thenReturn(userVec);

        // 후보 3개
        List<FeatureRow> rows = List.of(
                new FeatureRow(1L, 0.8, 0.7, 3, 12.0, 2),
                new FeatureRow(2L, 0.2, 0.3, 0, 120.0, 1),
                new FeatureRow(3L, 0.5, 0.4, 1, 10.0, 4)
        );
        when(recommendationJdbcRepository.findTopKFeatures(userVec, 30, userId)).thenReturn(rows);

        // LGBM score: 3번이 1등, 1번이 2등, 2번이 꼴등
        ScoreResponse scoreResponse = ScoreResponse.builder()
                .modelVersion("bootstrap_v1")
                .items(List.of(
                        new ScoreResponse.Item(1L, 0.82),
                        new ScoreResponse.Item(2L, 0.12),
                        new ScoreResponse.Item(3L, 0.90)
                ))
                .build();

        // ScoreRequest 내부 requestId는 매번 랜덤이라 any()로 받기
        when(mlScoringClient.score(any(ScoreRequest.class))).thenReturn(scoreResponse);

        // view 조회는 일부러 "뒤섞인 순서"로 반환 (서비스가 topIds 순서로 재정렬해야 함)
        List<CompanionViewResponse> views = List.of(
                new CompanionViewResponse(1L, "t1", "c1", null, 0, 4, false,
                        "img1", 100L, "u1", "20대", "M", CompanionStatus.OPEN, OffsetDateTime.now()),
                new CompanionViewResponse(3L, "t3", "c3", null, 0, 4, false,
                        "img3", 300L, "u3", "20대", "F", CompanionStatus.OPEN, OffsetDateTime.now())
        );
        when(companionRepository.findCompanionViewsByIds(anyList(), eq(userId))).thenReturn(views);

        // when
        CompanionRecommendationResponse res = recommendationService.getRecommendations(req, userId);

        // then
        assertThat(res.getSessionId()).isEqualTo(sessionId);
        assertThat(res.getAlgo()).isEqualTo("bootstrap_v1");
        assertThat(res.getCompanions()).hasSize(2);

        // score 순서: companionId 3 -> 1
        assertThat(res.getCompanions().get(0).getCompanionId()).isEqualTo(3L);
        assertThat(res.getCompanions().get(1).getCompanionId()).isEqualTo(1L);

        // verify: 후보 조회/score 호출/뷰 조회가 실행됐는지
        verify(userEmbeddingJdbcRepository).getEmbedding(userId);
        verify(recommendationJdbcRepository).findTopKFeatures(userVec, 30, userId);
        verify(mlScoringClient).score(any(ScoreRequest.class));
        verify(companionRepository).findCompanionViewsByIds(argThat(list -> list.size() == 2), eq(userId));

        log.info(res.getCompanions().toString());
    }
}
