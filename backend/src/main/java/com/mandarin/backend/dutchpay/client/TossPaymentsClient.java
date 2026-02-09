package com.mandarin.backend.dutchpay.client;

import com.mandarin.backend.dutchpay.dto.response.TossCancelResponse;
import com.mandarin.backend.dutchpay.dto.response.TossConfirmResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.RestTemplate;

import java.util.Map;

@Component
@Slf4j
public class TossPaymentsClient {

    @Qualifier("tossRestTemplate")
    private final RestTemplate restTemplate;
    private final String baseUrl = "https://api.tosspayments.com/v1/payments";

    @Value("${toss.secret-key}")
    private String secretKey;

    public TossPaymentsClient(@Qualifier("tossRestTemplate") RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }

    public TossConfirmResponse confirm(String paymentKey, String orderId, Long amount) {
        String url = baseUrl + "/confirm";

        Map<String, Object> body = Map.of(
                "paymentKey", paymentKey,
                "orderId", orderId,
                "amount", amount
        );

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.setBasicAuth(secretKey, "");

        HttpEntity<?> entity = new HttpEntity<>(body, headers);

        try {
            ResponseEntity<TossConfirmResponse> res =
                    restTemplate.postForEntity(url, entity, TossConfirmResponse.class);
            return res.getBody();
        } catch (HttpClientErrorException e) {
            log.error("Toss confirm failed: {}", e.getResponseBodyAsString());
            throw e;
        }
    }
    // https://docs.tosspayments.com/reference#%EA%B2%B0%EC%A0%9C-%EC%B7%A8%EC%86%8C
    public TossCancelResponse cancel(String paymentKey, String cancelReason) {
        String url = baseUrl + "/" + paymentKey + "/cancel";

        // body에 취소 사유 담기
        Map<String, Object> body = Map.of("cancelReason", cancelReason);

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.setBasicAuth(secretKey, "");

        HttpEntity<?> entity = new HttpEntity<>(body, headers);

        try {
            ResponseEntity<TossCancelResponse> res =
                    restTemplate.postForEntity(url, entity, TossCancelResponse.class);
            return res.getBody();
        } catch (HttpClientErrorException e) {
            log.error("Toss cancel failed: {}", e.getResponseBodyAsString());
            throw e;
        }
    }
}
