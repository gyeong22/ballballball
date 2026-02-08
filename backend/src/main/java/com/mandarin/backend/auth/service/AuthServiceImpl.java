package com.mandarin.backend.auth.service;

import com.mandarin.backend.auth.dto.TokenResponse;
import com.mandarin.backend.security.jwt.JwtTokenProvider;
import com.mandarin.backend.security.jwt.RefreshTokenRedisRepository;
import com.mandarin.backend.user.entity.SocialLogin;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.SocialLoginRepository;
import com.mandarin.backend.user.repository.UserRepository;
import io.jsonwebtoken.Claims;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;

@Service
public class AuthServiceImpl implements AuthService{
    private static final String PROVIDER_TEST = "TEST";
    private final JwtTokenProvider jwtTokenProvider;
    private final RefreshTokenRedisRepository refreshTokenRedisRepository;
    private final UserRepository userRepository;
    private final SocialLoginRepository socialLoginRepository;

    @Value("${ssafy.jwt.refresh-exp-min}")
    private long refreshExpMin;
    public AuthServiceImpl(JwtTokenProvider jwtTokenProvider,
                           RefreshTokenRedisRepository refreshTokenRedisRepository,
                           UserRepository userRepository,
                           SocialLoginRepository socialLoginRepository) {
        this.jwtTokenProvider = jwtTokenProvider;
        this.refreshTokenRedisRepository = refreshTokenRedisRepository;
        this.userRepository = userRepository;
        this.socialLoginRepository = socialLoginRepository;
    }

    @Override
    public TokenResponse refresh(String refreshToken) {
        if(refreshToken==null || refreshToken.isBlank() || !jwtTokenProvider.validateToken(refreshToken)) {
            throw new IllegalArgumentException("유효하지 않거나 만료된 리프레시 토큰입니다.");
        }

        Claims claims = jwtTokenProvider.parseClaims(refreshToken);
        Long userId = Long.valueOf(claims.getSubject());
        String role = claims.get(JwtTokenProvider.CLAIM_ROLE, String.class);

        if(role==null || role.isBlank()){
            throw new IllegalArgumentException("리프레시 토큰에 권한 정보가 존재하지 않습니다.");
        }
        if(!refreshTokenRedisRepository.matches(userId, refreshToken)) {
            throw new IllegalArgumentException("저장된 리프레시 토큰과 일치하지 않습니다. 다시 로그인하세요.");
        }

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 사용자입니다."));

        // 새로운 access token 발급
        String newAccessToken = jwtTokenProvider.createAccessToken(
                userId,
                role,
                user.getSignupCompleted(),
                user.getCompanionSurveyCompleted()
        );
        boolean signupCompleted = Boolean.TRUE.equals(user.getSignupCompleted());
        return new TokenResponse(newAccessToken, refreshToken, userId, role, false, signupCompleted);
    }

    @Override
    public void logout(Long userId) {
        refreshTokenRedisRepository.delete(userId);
    }

    @Override
    @Transactional
    public TokenResponse testLogin(String key) {
        String providerUserId = (key == null || key.isBlank()) ? "default" : key.trim();

        SocialLogin socialLogin = socialLoginRepository
                .findByProviderAndProviderUserId(PROVIDER_TEST, providerUserId)
                .orElseGet(() -> createTestUser(providerUserId));

        User user = socialLogin.getUser();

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
        return new TokenResponse(accessToken, refreshToken, user.getUserId(), user.getRole().name(), false, signupCompleted);
    }

    private SocialLogin createTestUser(String providerUserId) {
        User user = User.newSocialUser();
        userRepository.save(user);

        String name = "test_" + providerUserId;
        String email = "test+" + providerUserId + "@example.com";
        SocialLogin sl = SocialLogin.of(user, PROVIDER_TEST, providerUserId, name, email, null, null, null, null);
        return socialLoginRepository.save(sl);
    }
}
