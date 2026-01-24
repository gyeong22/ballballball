package com.mandarin.backend.security.jwt;

import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Date;

@Component
public class JwtTokenProvider {
    public static final String CLAIM_ROLE = "role";
    private final JwtProperties props;
    private final SecretKey secretKey;

    public JwtTokenProvider(JwtProperties props){
        this.props = props;
        this.secretKey = Keys.hmacShaKeyFor(
                props.getSecret().getBytes(StandardCharsets.UTF_8)
        );
    }

    public String createAccessToken(Long userId, String role) {
        Instant now = Instant.now();
        Instant exp = now.plus(props.getAccessExpMin(), ChronoUnit.MINUTES);

        return Jwts.builder()
                .subject(String.valueOf(userId))
                .claim(CLAIM_ROLE, role)
                .issuedAt(Date.from(now))
                .expiration(Date.from(exp))
                .signWith(secretKey)
                .compact();
    }

    public String createRefreshToken(Long userId){
        return null;
    }

    public boolean validateToken(String token){
        return true;
    }

    public Long getUserId(String token){
        return null;
    }

    public String getRole(String token){
        return null;
    }
}
