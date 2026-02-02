package com.mandarin.backend.security.jwt;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Value; // ✅ 추가
import org.springframework.http.HttpHeaders;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;

@Component
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private final JwtTokenProvider jwtTokenProvider;

    // ✅ 추가: dev에서 app.security.open=true면 "필터 자체를 아예 안 탐"
    @Value("${app.security.open:false}")
    private boolean open;

    public JwtAuthenticationFilter(JwtTokenProvider jwtTokenProvider) {
        this.jwtTokenProvider = jwtTokenProvider;
    }

    @Override
    protected boolean shouldNotFilter(HttpServletRequest request) {
        // ✅ [추가] 개발 전체 오픈이면 JWT 필터 자체를 스킵
        // (permitAll + 필터 스킵 = 팀원들이 토큰 신경쓸 일이 0)
        if (open) return true;

        String uri = request.getRequestURI();
        String method = request.getMethod();
        System.out.println("[JWT shouldNotFilter] method=" + method + ", uri=" + uri);

        // Community 읽기 요청은 JWT 필터 스킵 (인증 없이 조회 가능)
//        if ("GET".equalsIgnoreCase(method) && uri.startsWith("/api/v1/community/")) {
//            return true;
//        }

        return uri.startsWith("/api/v1/oauth/")
                || uri.startsWith("/api/v1/auth/")
                || uri.equals("/swagger-ui")
                || uri.equals("/swagger-ui.html")
                || uri.startsWith("/swagger-ui/")
                || uri.startsWith("/v3/api-docs")
                || uri.startsWith("/v3/api-docs/")
                || uri.equals("/ws")
                || uri.startsWith("/ws/")
                || uri.equals("/error")
                || uri.equals(("/api/v1/news/crawling"))
                ;
    }

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain filterChain
    ) throws ServletException, IOException {

        // 이미 인증이 들어있으면 패스
        if (SecurityContextHolder.getContext().getAuthentication() != null) {
            filterChain.doFilter(request, response);
            return;
        }

        String token = resolveBearerToken(request);

        // ✅ 기존 로직이 이미 안전함:
        // 토큰 없거나 검증 실패면 "그냥 통과" (401을 여기서 만들지 않음)
        if (!StringUtils.hasText(token) || !jwtTokenProvider.validateToken(token)) {
            filterChain.doFilter(request, response);
            return;
        }

        Authentication authentication = jwtTokenProvider.getAuthentication(token);
        if (authentication != null) {
            SecurityContextHolder.getContext().setAuthentication(authentication);
        }

        filterChain.doFilter(request, response);
    }

    private String resolveBearerToken(HttpServletRequest request) {
        String header = request.getHeader(HttpHeaders.AUTHORIZATION);
        if (!StringUtils.hasText(header)) return null;
        if (header.startsWith("Bearer ")) return header.substring(7);
        return null;
    }
}
