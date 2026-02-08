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
    @Value("${ssafy.jwt.access-exp-min}")
    private int accessExpMin;
    @Value("${ssafy.jwt.refresh-exp-min}")
    private int refreshExpMin;
}