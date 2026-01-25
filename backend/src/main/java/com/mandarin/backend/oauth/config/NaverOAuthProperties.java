package com.mandarin.backend.oauth.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

@Getter
@Setter
@Component
@ConfigurationProperties(prefix = "oauth.naver")
public class NaverOAuthProperties {
    private String clientId;
    private String clientSecret;
    private String redirectUri;

    private String authorizeUrl;
    private String tokenUrl;
    private String profileUrl;
}
