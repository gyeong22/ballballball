package com.mandarin.backend.security.jwt;

import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;

import java.time.Duration;
import java.util.Optional;

@Component
public class RefreshTokenRedisRepository {
    private static final String KEY_PREFIX = "RT:";
    private final StringRedisTemplate redisTemplate;

    public RefreshTokenRedisRepository(StringRedisTemplate redisTemplate) {
        this.redisTemplate = redisTemplate;
    }

    // RT:{userId} 형태의 Redis Key 생성
    private String key(Long userId){
        return KEY_PREFIX + userId;
    }

    // RefreshToken 저장
    public void save(Long userId, String refreshToken, Duration ttl){
        if(userId == null) throw new IllegalArgumentException("userId는 필수입니다.");

        if(refreshToken==null || refreshToken.isBlank()){
            throw new IllegalArgumentException("refreshToken이 존재하지 않습니다.");
        }

        if(ttl==null | ttl.isNegative() || ttl.isZero()){
            throw new IllegalArgumentException("TTL은 0보다 큰 값이어야 합니다.");
        }

        redisTemplate.opsForValue().set(key(userId), refreshToken, ttl);
    }

    public Optional<String> findByUserId(Long userId){
        if(userId == null) return Optional.empty();
        return Optional.ofNullable(redisTemplate.opsForValue().get(key(userId)));
    }

    // refresh token 삭제
    public void delete(Long userId){
        if(userId == null) return;
        redisTemplate.delete(key(userId));
    }

    // refresh token 일치 여부 검증
    public boolean matches(Long userId, String refreshToken) {
        if(userId==null || refreshToken==null || refreshToken.isBlank()) return false;
        String saved = redisTemplate.opsForValue().get(key(userId));
        return refreshToken.equals(saved);
    }
}
