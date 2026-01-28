package com.mandarin.backend.security.jwt;

import com.mandarin.backend.security.principal.UserPrincipal;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Collection;
import java.util.Date;

@Component
public class JwtTokenProvider {
    public static final String CLAIM_ROLE = "role";
    public static final String CLAIM_SIGNUP_COMPLETED = "signupCompleted";
    public static final String CLAIM_COMPANION_SURVEY_COMPLETED = "companionSurveyCompleted";
    private final JwtProperties props;
    private final SecretKey secretKey;

    public JwtTokenProvider(JwtProperties props) {
        this.props = props;
        this.secretKey = Keys.hmacShaKeyFor(
                props.getSecret().getBytes(StandardCharsets.UTF_8)
        );
    }

    public String createAccessToken(Long userId, String role, Boolean signupCompleted, Boolean companionSurveyCompleted) {
        Instant now = Instant.now();
        Instant exp = now.plus(props.getAccessExpMin(), ChronoUnit.MINUTES);

        return Jwts.builder()
                .subject(String.valueOf(userId))
                .claim(CLAIM_ROLE, role)
                .claim(CLAIM_SIGNUP_COMPLETED, Boolean.TRUE.equals(signupCompleted))
                .claim(CLAIM_COMPANION_SURVEY_COMPLETED, Boolean.TRUE.equals(companionSurveyCompleted))
                .issuedAt(Date.from(now))
                .expiration(Date.from(exp))
                .signWith(secretKey)
                .compact();
    }

    public String createRefreshToken(Long userId, String role) {
        Instant now = Instant.now();
        Instant exp = now.plus(props.getRefreshExpMin(), ChronoUnit.MINUTES);

        return Jwts.builder()
                .subject(String.valueOf(userId))
                .claim(CLAIM_ROLE, role)
                .issuedAt(Date.from(now))
                .expiration(Date.from(exp))
                .signWith(secretKey)
                .compact();
    }

    public boolean validateToken(String token) {
        try {
            parseClaims(token);
            return true;
        } catch (JwtException | IllegalArgumentException e) {
            return false;
        }
    }

    public Claims parseClaims(String token) {
        return Jwts.parser()
                .verifyWith(secretKey)
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }

    // JWT -> Security 인증 정보 변환
    public Authentication getAuthentication(String token) {
        Claims claims = parseClaims(token);

        Long userId = Long.valueOf(claims.getSubject());
        String role = claims.get(CLAIM_ROLE, String.class);

        UserPrincipal principal = new UserPrincipal(userId, role);

        // role을 권한으로 넣어줌 (ROLE_USER 형태 권장)
        Collection<? extends GrantedAuthority> authorities = (role != null && !role.isBlank())
                ? java.util.List.of(new org.springframework.security.core.authority.SimpleGrantedAuthority(role))
                : java.util.Collections.emptyList();

        return new UsernamePasswordAuthenticationToken(
                principal, null, authorities
        );
    }


}
