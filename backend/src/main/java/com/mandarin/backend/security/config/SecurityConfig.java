package com.mandarin.backend.security.config;

import com.mandarin.backend.security.handler.JwtAccessDeniedHandler;
import com.mandarin.backend.security.handler.JwtAuthenticationEntryPoint;
import com.mandarin.backend.security.jwt.JwtAuthenticationFilter;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value; // ✅ [추가] 프로퍼티 주입
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

import java.util.List;
import java.util.stream.Stream;

@Configuration
@EnableWebSecurity
@RequiredArgsConstructor
public class SecurityConfig {

    private final JwtAuthenticationFilter jwtAuthenticationFilter;
    private final JwtAuthenticationEntryPoint authenticationEntryPoint;
    private final JwtAccessDeniedHandler accessDeniedHandler;


    @Value("${app.security.open:false}")
    private boolean open;

    @Value("#{'${app.security.permit-all-paths:}'.empty ? T(java.util.List).of() : '${app.security.permit-all-paths:}'.split(',')}")
    private List<String> permitAllPaths;

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {

        http
                .cors(cors -> cors.disable())
                // CSRF 비활성화 (JWT는 필요 없음)
                .csrf(csrf -> csrf.disable())

                // 세션 사용 안 함 (JWT stateless)
                .sessionManagement(session ->
                        session.sessionCreationPolicy(SessionCreationPolicy.STATELESS)
                )

                // 폼 로그인, httpBasic 비활성화
                .formLogin(form -> form.disable())
                .httpBasic(basic -> basic.disable())

                // 예외 처리
                // ※ open=true일 때는 거의 호출되지 않지만,
                //    open=false(운영)에서는 반드시 필요
                .exceptionHandling(ex -> ex
                        .authenticationEntryPoint(authenticationEntryPoint) // 401
                        .accessDeniedHandler(accessDeniedHandler)             // 403
                )


                .authorizeHttpRequests(auth -> {
                    if (open) {
                        auth.anyRequest().permitAll();
                    } else {
                        String[] publicPaths = Stream.concat(
                                Stream.of(
                                        "/ws",
                                        "/ws/**",
                                        "/api/v1/auth/**",
                                        "/api/v1/oauth/**",
                                        "/swagger-ui",
                                        "/swagger-ui.html",
                                        "/swagger-ui/**",
                                        "/v3/api-docs",
                                        "/v3/api-docs/**",
                                        "/api/v1/users/teams",
                                        "/api/v1/users/baseball-level",
                                        "/api/v1/news/crawling"
                                ),
                                permitAllPaths.stream()
                                        .map(String::trim)
                                        .filter(path -> !path.isBlank())
                        ).toArray(String[]::new);

                        auth.requestMatchers(publicPaths).permitAll();

                        // 나머지는 인증 필요
                        auth.anyRequest().authenticated();
                    }
                })

                // JWT 인증 필터
                // ※ open=true여도 필터는 실행될 수 있으므로
                //    필터 내부에서 "토큰 없으면 그냥 통과"해야 함
                .addFilterBefore(
                        jwtAuthenticationFilter,
                        UsernamePasswordAuthenticationFilter.class
                );

        return http.build();
    }
}
