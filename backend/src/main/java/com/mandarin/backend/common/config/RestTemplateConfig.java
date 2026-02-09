package com.mandarin.backend.common.config;

import org.springframework.boot.web.client.RestTemplateBuilder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;
import org.springframework.web.client.RestTemplate;

@Configuration
public class RestTemplateConfig {

    @Bean
    @Primary
    public RestTemplate internalRestTemplate() {
        return new RestTemplate();
    }

    @Bean(name = "tossRestTemplate")
    public RestTemplate tossRestTemplate() {
        return new RestTemplate();
    }
}
