package com.mandarin.backend.security.jwt;

import lombok.Getter;
import lombok.Setter;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;


@Component
@Getter
@Setter
public class JwtProperties {

    @Value("${JWT_SECRET}")
    private String secret;
    @Value("${JWT_ACCESS_EXP_MIN:60}")
    private int accessExpMin;
    @Value("${JWT_REFRESH_EXP_MIN:1440}")
    private int refreshExpMin;
}