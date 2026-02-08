package com.mandarin.backend.oauth.service;

import com.mandarin.backend.auth.dto.TokenResponse;
import com.mandarin.backend.oauth.client.NaverOAuthClient;
import com.mandarin.backend.oauth.config.NaverOAuthProperties;
import com.mandarin.backend.oauth.dto.NaverProfileResponse;
import com.mandarin.backend.oauth.dto.NaverTokenResponse;
import com.mandarin.backend.security.jwt.JwtTokenProvider;
import com.mandarin.backend.security.jwt.RefreshTokenRedisRepository;
import com.mandarin.backend.user.entity.SocialLogin;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.SocialLoginRepository;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.security.SecureRandom;
import java.time.Duration;
import java.util.Base64;
import java.util.Optional;

@Service
@Slf4j
public class OAuthServiceImpl implements OAuthService{
    private static final String PROVIDER_NAVER = "NAVER";
    private static final String STATE_PREFIX = "OAUTH:STATE:";

    private final NaverOAuthProperties props;
    private final NaverOAuthClient naverClient;
    private final UserRepository userRepository;
    private final SocialLoginRepository socialLoginRepository;
    private final JwtTokenProvider jwtTokenProvider;
    private final RefreshTokenRedisRepository refreshTokenRedisRepository;
    private final StringRedisTemplate redisTemplate;

    private final long STATE_TTL_SECONDS=300;
    @Value("${ssafy.jwt.refresh-exp-min}")
    private long refreshExpMin;

    public OAuthServiceImpl(NaverOAuthProperties props,
                            NaverOAuthClient naverClient,
                            UserRepository userRepository,
                            SocialLoginRepository socialLoginRepository,
                            JwtTokenProvider jwtTokenProvider,
                            RefreshTokenRedisRepository refreshTokenRedisRepository,
                            StringRedisTemplate redisTemplate) {
        this.props = props;
        this.naverClient = naverClient;
        this.userRepository = userRepository;
        this.socialLoginRepository = socialLoginRepository;
        this.jwtTokenProvider = jwtTokenProvider;
        this.refreshTokenRedisRepository = refreshTokenRedisRepository;
        this.redisTemplate = redisTemplate;
    }

    @Override
    @Transactional
    public TokenResponse loginWithNaver(String code, String state) {
        validateAndConsumeState(state);

        // 1) 네이버 토큰 교환
        NaverTokenResponse token = naverClient.exchangeCodeForToken(code, state);
        if (token == null || token.getAccessToken() == null) {
            throw new OAuthException("NAVER_TOKEN_ERROR", "네이버 토큰 발급에 실패했습니다.");
        }

        // 2) 네이버 프로필 조회
        NaverProfileResponse profile = naverClient.fetchProfile(token.getAccessToken());
        if (profile == null || profile.getResponse() == null || profile.getResponse().getId() == null) {
            throw new OAuthException("NAVER_PROFILE_ERROR", "네이버 프로필 조회에 실패했습니다.");
        }

        log.info("NAVER profile: id={}, name={}, email={}, gendr={}, age={}, birthYar={}, mobile={}",
                profile.getResponse().getId(),
                profile.getResponse().getName(),
                profile.getResponse().getEmail(),
                profile.getResponse().getGender(),
                profile.getResponse().getAge(),
                profile.getResponse().getBirthyear(),
                profile.getResponse().getMobile()
        );

        String providerUserId = profile.getResponse().getId();

        // 3) 기존/신규 분기: (provider, providerUserId)로 social_login 조회
        SocialLogin socialLogin;
        boolean isNewUser;
        Optional<SocialLogin> existingLogin = socialLoginRepository
                .findByProviderAndProviderUserId(PROVIDER_NAVER, providerUserId);
        if (existingLogin.isPresent()) {
            socialLogin = existingLogin.get();
            isNewUser = false;
        } else {
            socialLogin = signUpNewUserAndSocialLogin(profile);
            isNewUser = true;
        }

        User user = socialLogin.getUser();

        // 4) JWT 발급 + Redis RT 저장
        String accessToken = jwtTokenProvider.createAccessToken(
                user.getUserId(),
                user.getRole().name(),
                user.getSignupCompleted(),
                user.getCompanionSurveyCompleted()
        );
        String refreshToken = jwtTokenProvider.createRefreshToken(user.getUserId(), user.getRole().name());
        Duration ttl = Duration.ofMinutes(refreshExpMin);
        refreshTokenRedisRepository.save(user.getUserId(), refreshToken, ttl);

        boolean signupCompleted = Boolean.TRUE.equals(user.getSignupCompleted());
        return new TokenResponse(accessToken, refreshToken, user.getUserId(), user.getRole().name(), isNewUser, signupCompleted);
    }

    @Override
    public String createNaverLoginUrl() {
        String state = generateState();
        saveState(state);
        return buildAuthorizeUrl(state);
    }


    private SocialLogin signUpNewUserAndSocialLogin(NaverProfileResponse profile) {
        // 신규 유저: 온보딩 미완료 user 생성(필드 null) + social_login 연결
        User user = User.newSocialUser();

        userRepository.save(user);

        String providerUserId = profile.getResponse().getId();
        String name = profile.getResponse().getName();
        String email = profile.getResponse().getEmail();
        String gender= profile.getResponse().getGender();
        String age = profile.getResponse().getAge();
        String birthYear= profile.getResponse().getBirthyear();
        String mobile = profile.getResponse().getMobile();

        user.setName(name);
        user.setEmail(email);

        SocialLogin sl = SocialLogin.of(user, PROVIDER_NAVER, providerUserId, name, email, gender, age, birthYear, mobile);
        return socialLoginRepository.save(sl);
    }

    // ---------------- state 저장/검증(파일 분리 없이 여기서만) ----------------

    private void saveState(String state) {
        redisTemplate.opsForValue().set(STATE_PREFIX + state, PROVIDER_NAVER, Duration.ofSeconds(STATE_TTL_SECONDS));
    }

    private void validateAndConsumeState(String state) {
        String key = STATE_PREFIX + state;
        String saved = redisTemplate.opsForValue().get(key);
        if (!PROVIDER_NAVER.equals(saved)) {
            throw new OAuthException("INVALID_STATE", "잘못된 state 값입니다. 다시 로그인 해주세요.");
        }
        redisTemplate.delete(key); // 1회용 소비
    }

    // ----------------------------------------------------------------------

    private String buildAuthorizeUrl(String state) {
        String redirect = URLEncoder.encode(props.getRedirectUri(), StandardCharsets.UTF_8);
        return props.getAuthorizeUrl()
                + "?response_type=code"
                + "&client_id=" + url(props.getClientId())
                + "&redirect_uri=" + redirect
                + "&state=" + url(state);
    }

    private String generateState() {
        byte[] bytes = new byte[24];
        new SecureRandom().nextBytes(bytes);
        return Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
    }

    private String url(String v) {
        return URLEncoder.encode(v, StandardCharsets.UTF_8);
    }
}
