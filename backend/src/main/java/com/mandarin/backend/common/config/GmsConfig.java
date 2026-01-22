package com.mandarin.backend.common.config;

import lombok.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.client.RestTemplate;

@Configuration
public class GmsConfig {
    @Bean
    public RestTemplate gmsRestTemplate(
            @Value("${gms.api-key}") String apiKey
    ) {
        RestTemplate rt = new RestTemplate();
        rt.getInterceptors().add((req, body, ex) -> {
            req.getHeaders().setContentType(MediaType.APPLICATION_JSON);
            req.getHeaders().setBearerAuth(apiKey);
            return ex.execute(req, body);
        });
        return rt;
    }
}
