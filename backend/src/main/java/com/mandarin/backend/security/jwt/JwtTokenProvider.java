package com.mandarin.backend.security.jwt;

import org.springframework.stereotype.Component;

@Component
public class JwtTokenProvider {
    public String createAccessToeken(Long userId, String role){
        return null;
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
