package com.mandarin.backend.oauth.client;

import com.mandarin.backend.oauth.config.NaverOAuthProperties;
import com.mandarin.backend.oauth.dto.NaverProfileResponse;
import com.mandarin.backend.oauth.dto.NaverTokenResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.web.reactive.function.client.WebClient;
import org.springframework.web.util.UriComponentsBuilder;

@Component
@RequiredArgsConstructor
public class NaverOAuthWebClient implements NaverOAuthClient {
    private final NaverOAuthProperties props;
    private final WebClient webClient = WebClient.builder().build();

    @Override
    public NaverTokenResponse exchangeCodeForToken(String code, String state) {
        String url = UriComponentsBuilder.fromHttpUrl(props.getTokenUrl())
                .queryParam("grant_type", "authorization_code")
                .queryParam("client_id", props.getClientId())
                .queryParam("client_secret", props.getClientSecret())
                .queryParam("code", code)
                .queryParam("state", state)
                .queryParam("redirect_uri", props.getRedirectUri())
                .build(true)
                .toUriString();

        return webClient.get()
                .uri(url)
                .accept(MediaType.APPLICATION_JSON)
                .retrieve()
                .bodyToMono(NaverTokenResponse.class)
                .block();
    }

    @Override
    public NaverProfileResponse fetchProfile(String accessToken) {
        return webClient.get()
                .uri(props.getProfileUrl())
                .header(HttpHeaders.AUTHORIZATION, "Bearer " + accessToken)
                .accept(MediaType.APPLICATION_JSON)
                .retrieve()
                .bodyToMono(NaverProfileResponse.class)
                .block();
    }
}
