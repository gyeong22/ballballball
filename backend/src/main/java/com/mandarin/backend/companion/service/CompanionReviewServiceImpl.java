package com.mandarin.backend.companion.service;

import com.mandarin.backend.companion.dto.ReviewCreateRequest;
import com.mandarin.backend.companion.dto.ReviewResponse;
import com.mandarin.backend.companion.entity.Companion;
import com.mandarin.backend.companion.entity.CompanionReview;
import com.mandarin.backend.companion.entity.CompanionStatus;
import com.mandarin.backend.companion.entity.ParticipantStatus;
import com.mandarin.backend.companion.repository.CompanionRepository;
import com.mandarin.backend.companion.repository.CompanionReviewRepository;
import com.mandarin.backend.companion.repository.ParticipantRepository;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class CompanionReviewServiceImpl implements CompanionReviewService {

    private final CompanionReviewRepository companionReviewRepository;
    private final CompanionRepository companionRepository;
    private final ParticipantRepository participantRepository;
    private final UserRepository userRepository;

    private static final BigDecimal MIN_TEMP = BigDecimal.ZERO;
    private static final BigDecimal MAX_TEMP = new BigDecimal("99.0");

    private static final Map<Integer, BigDecimal> RATING_DELTA = Map.of(
            1, new BigDecimal("-0.5"),
            2, new BigDecimal("-0.3"),
            3, BigDecimal.ZERO,
            4, new BigDecimal("0.2"),
            5, new BigDecimal("0.5")
    );

    @Override
    @Transactional
    public void createReview(Long companionId, Long reviewerId, ReviewCreateRequest request) {
        Long revieweeId = request.getRevieweeId();
        int rating = request.getRating();

        // 자기 자신 리뷰 불가
        if (reviewerId.equals(revieweeId)) {
            throw new IllegalArgumentException("자기 자신에게는 리뷰를 작성할 수 없습니다.");
        }

        // 동행 존재 확인
        Companion companion = companionRepository.findById(companionId)
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 동행입니다."));

        // 종료된 동행만 리뷰 가능
        if (companion.getStatus() != CompanionStatus.CLOSE) {
            throw new IllegalStateException("종료된 동행에만 리뷰를 작성할 수 있습니다.");
        }

        // 리뷰어가 참가자인지 확인
        participantRepository.findByCompanionIdAndParticipantId(companionId, reviewerId)
                .filter(p -> p.getStatus() == ParticipantStatus.ACTIVE)
                .orElseThrow(() -> new IllegalArgumentException("해당 동행의 참가자만 리뷰를 작성할 수 있습니다."));

        // 리뷰 대상이 참가자인지 확인
        participantRepository.findByCompanionIdAndParticipantId(companionId, revieweeId)
                .filter(p -> p.getStatus() == ParticipantStatus.ACTIVE)
                .orElseThrow(() -> new IllegalArgumentException("해당 동행의 참가자에게만 리뷰를 작성할 수 있습니다."));

        // 중복 리뷰 방지
        if (companionReviewRepository.existsByCompanionIdAndReviewerIdAndRevieweeId(companionId, reviewerId, revieweeId)) {
            throw new IllegalStateException("이미 해당 동행에서 이 사용자에게 리뷰를 작성했습니다.");
        }

        // 리뷰 저장
        CompanionReview review = CompanionReview.create(companionId, reviewerId, revieweeId, rating);
        companionReviewRepository.save(review);

        // 동행 온도 업데이트
        User reviewee = userRepository.findById(revieweeId)
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 사용자입니다."));

        BigDecimal delta = RATING_DELTA.get(rating);
        BigDecimal newTemp = reviewee.getCompanionTemperature().add(delta);
        newTemp = newTemp.max(MIN_TEMP).min(MAX_TEMP);
        reviewee.setCompanionTemperature(newTemp);
    }

    @Override
    public List<ReviewResponse> getReviewsByCompanion(Long companionId) {
        List<CompanionReview> reviews = companionReviewRepository.findAllByCompanionId(companionId);
        return toResponseList(reviews);
    }

    @Override
    public List<ReviewResponse> getReviewsByUser(Long userId) {
        List<CompanionReview> reviews = companionReviewRepository.findAllByRevieweeId(userId);
        return toResponseList(reviews);
    }

    private List<ReviewResponse> toResponseList(List<CompanionReview> reviews) {
        List<Long> reviewerIds = reviews.stream()
                .map(CompanionReview::getReviewerId)
                .distinct()
                .toList();

        Map<Long, User> userMap = userRepository.findAllById(reviewerIds).stream()
                .collect(Collectors.toMap(User::getUserId, Function.identity()));

        return reviews.stream()
                .map(r -> {
                    User reviewer = userMap.get(r.getReviewerId());
                    String nickname = reviewer != null ? reviewer.getNickname() : null;
                    return new ReviewResponse(
                            r.getCompanionReviewId(),
                            r.getCompanionId(),
                            r.getReviewerId(),
                            nickname,
                            r.getRevieweeId(),
                            r.getRating(),
                            r.getCreatedAt()
                    );
                })
                .toList();
    }
}
