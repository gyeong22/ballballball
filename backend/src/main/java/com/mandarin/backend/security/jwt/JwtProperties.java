package com.mandarin.backend.security.jwt;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;

@Getter
@Setter
@ConfigurationProperties(prefix = "ssafy.jwt")
public class JwtProperties {
    private String secret;
    private int accessExpMin;
    private int refreshExpMin;
}