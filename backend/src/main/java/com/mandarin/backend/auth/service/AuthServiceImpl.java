package com.mandarin.backend.auth.service;

import com.mandarin.backend.auth.dto.TokenResponse;
import com.mandarin.backend.security.jwt.JwtTokenProvider;
import com.mandarin.backend.security.jwt.RefreshTokenRedisRepository;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import io.jsonwebtoken.Claims;
import org.springframework.stereotype.Service;

@Service
public class AuthServiceImpl implements AuthService{
    private final JwtTokenProvider jwtTokenProvider;
    private final RefreshTokenRedisRepository refreshTokenRedisRepository;
    private final UserRepository userRepository;
    public AuthServiceImpl(JwtTokenProvider jwtTokenProvider,
                           RefreshTokenRedisRepository refreshTokenRedisRepository,
                           UserRepository userRepository) {
        this.jwtTokenProvider = jwtTokenProvider;
        this.refreshTokenRedisRepository = refreshTokenRedisRepository;
        this.userRepository = userRepository;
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
}
