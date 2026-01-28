package com.mandarin.backend.recommendation.listener;

import com.mandarin.backend.recommendation.event.CompanionApplyEvent;
import com.mandarin.backend.recommendation.event.CompanionReviewEvent;
import com.mandarin.backend.recommendation.event.PostReactionEvent;
import com.mandarin.backend.recommendation.service.UserEmbeddingService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.springframework.transaction.event.TransactionalEventListener;
import org.springframework.transaction.event.TransactionPhase;

@Component
@Slf4j
public class UserEmbeddingEventListener {

    private final UserEmbeddingService userEmbeddingService;

    public UserEmbeddingEventListener(UserEmbeddingService userEmbeddingService) {
        this.userEmbeddingService = userEmbeddingService;
    }

}
