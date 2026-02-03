package com.mandarin.backend.recommendation.client;

import com.mandarin.backend.recommendation.dto.ScoreRequest;
import com.mandarin.backend.recommendation.dto.ScoreResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

@Component
@RequiredArgsConstructor
public class MlScoringClient {
    private final RestTemplate restTemplate;

    private String scoreUrl = "http:///172.26.11.65:5000/score";

    public ScoreResponse score(ScoreRequest request) {
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<ScoreRequest> entity = new HttpEntity<>(request, headers);

        ResponseEntity<ScoreResponse> response =
                restTemplate.postForEntity(scoreUrl, entity, ScoreResponse.class);

        return response.getBody();
    }
}
