package com.mandarin.backend.onboarding.service;

import com.mandarin.backend.auth.dto.TokenResponse;
import com.mandarin.backend.onboarding.dto.OnboardingAnswerSubmitRequest;
import com.mandarin.backend.onboarding.dto.OnboardingQuestionResponse;
import com.mandarin.backend.onboarding.dto.OnboardingSubmitResponse;
import com.mandarin.backend.onboarding.entity.OnboardingOption;
import com.mandarin.backend.onboarding.entity.OnboardingQuestion;
import com.mandarin.backend.onboarding.entity.UserOnboardingAnswer;
import com.mandarin.backend.onboarding.repository.OnboardingRepository;
import com.mandarin.backend.onboarding.repository.UserOnboardingAnswerRepository;
import com.mandarin.backend.security.jwt.JwtProperties;
import com.mandarin.backend.security.jwt.JwtTokenProvider;
import com.mandarin.backend.security.jwt.RefreshTokenRedisRepository;
import com.mandarin.backend.user.embedding.service.UserEmbService;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import jakarta.persistence.EntityNotFoundException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.util.List;

@Service
public class OnboardingServiceImpl implements OnboardingService {
    private final OnboardingRepository onboardingRepository;
    private final UserRepository userRepository;
    private final UserOnboardingAnswerRepository userOnboardingAnswerRepository;
    private final JwtTokenProvider jwtTokenProvider;
    private final RefreshTokenRedisRepository refreshTokenRedisRepository;
    private final JwtProperties jwtProperties;
    private final UserEmbService userEmbService;

    public OnboardingServiceImpl(OnboardingRepository onboardingRepository,
                                 UserRepository userRepository,
                                 UserOnboardingAnswerRepository userOnboardingAnswerRepository,
                                 JwtTokenProvider jwtTokenProvider,
                                 RefreshTokenRedisRepository refreshTokenRedisRepository,
                                 JwtProperties jwtProperties,
                                 UserEmbService userEmbService) {
        this.onboardingRepository = onboardingRepository;
        this.userRepository =userRepository;
        this.userOnboardingAnswerRepository = userOnboardingAnswerRepository;
        this.jwtTokenProvider = jwtTokenProvider;
        this.refreshTokenRedisRepository = refreshTokenRedisRepository;
        this.jwtProperties = jwtProperties;
        this.userEmbService = userEmbService;
    }

    @Override
    @Transactional(readOnly = true)
    public List<OnboardingQuestionResponse> getQuestions() {

        List<OnboardingQuestion> questions =
                onboardingRepository.findAllWithOptionsOrderBy();

        return questions.stream()
                .map(q -> new OnboardingQuestionResponse(
                        q.getQuestionId(),
                        q.getCode(),
                        q.getTitle(),
                        q.getAnswerType(),
                        q.getMaxSelect(),
                        q.getOptions().stream()
                                .map(o -> new OnboardingQuestionResponse.OptionResponse(
                                        o.getOptionId(),
                                        o.getLabel(),
                                        o.getValueCode()
                                ))
                                .toList()
                ))
                .toList();
    }

    @Override
    @Transactional
    public OnboardingSubmitResponse submitAnswer(Long userId, OnboardingAnswerSubmitRequest req) {

        if (req.getQuestionId() == null) {
            throw new IllegalArgumentException("questionId는 필수입니다.");
        }
        if (req.getOptionIds() == null || req.getOptionIds().isEmpty()) {
            throw new IllegalArgumentException("optionIds는 1개 이상 필요합니다.");
        }

        OnboardingQuestion question = onboardingRepository.findByIdWithOptions(req.getQuestionId());
        if (question == null) {
            throw new EntityNotFoundException("질문이 존재하지 않습니다. questionId=" + req.getQuestionId());
        }

        List<Long> distinctOptionIds = req.getOptionIds().stream()
                .filter(id -> id != null)
                .distinct()
                .toList();

        if (question.getAnswerType().name().equals("SINGLE") && distinctOptionIds.size() != 1) {
            throw new IllegalArgumentException("1개만 선택해주세요.");
        }
        if (distinctOptionIds.size() > question.getMaxSelect()) {
            throw new IllegalArgumentException("선택 개수가 maxSelect를 초과했습니다.");
        }

        var validOptionIdSet = question.getOptions().stream()
                .map(OnboardingOption::getOptionId)
                .collect(java.util.stream.Collectors.toSet());

        boolean allValid = distinctOptionIds.stream().allMatch(validOptionIdSet::contains);
        if (!allValid) {
            throw new IllegalArgumentException("optionIds에 해당 질문 소속이 아닌 값이 포함되어 있습니다.");
        }

        userOnboardingAnswerRepository.deleteByUser_UserIdAndQuestion_QuestionId(userId, question.getQuestionId());

        User userRef = userRepository.getReferenceById(userId);
        boolean wasCompanionSurveyCompleted = Boolean.TRUE.equals(userRef.getCompanionSurveyCompleted());

        List<UserOnboardingAnswer> answers = question.getOptions().stream()
                .filter(o -> distinctOptionIds.contains(o.getOptionId()))
                .map(o -> UserOnboardingAnswer.of(userRef, question, o))
                .toList();

        userOnboardingAnswerRepository.saveAll(answers);

        long totalQuestionCount = onboardingRepository.count();
        TokenResponse token = null;
        if (totalQuestionCount > 0) {
            long answeredQuestionCount = userOnboardingAnswerRepository.countDistinctQuestionByUserId(userId);
            if (answeredQuestionCount == totalQuestionCount && !Boolean.TRUE.equals(userRef.getCompanionSurveyCompleted())) {
                userRef.setCompanionSurveyCompleted(true);
            }
        }

        if (!wasCompanionSurveyCompleted && Boolean.TRUE.equals(userRef.getCompanionSurveyCompleted())) {
            token = issueTokens(userRef);

            userEmbService.createUserEmbeddingFromOnboarding(userId);
        }

        return new OnboardingSubmitResponse(
                Boolean.TRUE.equals(userRef.getCompanionSurveyCompleted()),
                token
        );
    }

    private TokenResponse issueTokens(User user) {
        String role = user.getRole().name();
        String accessToken = jwtTokenProvider.createAccessToken(
                user.getUserId(),
                role,
                user.getSignupCompleted(),
                user.getCompanionSurveyCompleted()
        );
        String refreshToken = jwtTokenProvider.createRefreshToken(user.getUserId(), role);
        Duration ttl = Duration.ofMinutes(jwtProperties.getRefreshExpMin());
        refreshTokenRedisRepository.save(user.getUserId(), refreshToken, ttl);
        boolean signupCompleted = Boolean.TRUE.equals(user.getSignupCompleted());
        return new TokenResponse(accessToken, refreshToken, user.getUserId(), role, false, signupCompleted);
    }

}
