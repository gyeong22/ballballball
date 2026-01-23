package com.mandarin.backend.common.config;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.HttpEntity;
import org.springframework.http.ResponseEntity;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.web.client.RestTemplate;

import static org.assertj.core.api.Assertions.assertThat;

@SpringBootTest
@ActiveProfiles("dev")
@Tag("integration")
@Slf4j
class GmsChatCompletionIntegrationTest {

    @Autowired
    RestTemplate gmsRestTemplate;

    @Autowired
    ObjectMapper objectMapper;

    @Value("${gms.base-url}")
    String baseUrl;

    @Test
    void chat_completions_should_work() throws Exception {

        String url = baseUrl.endsWith("/")
                ? baseUrl + "chat/completions"
                : baseUrl + "/chat/completions";

        ObjectNode payload = objectMapper.createObjectNode();
        payload.put("model", "gpt-4.1-nano");

        ArrayNode messages = payload.putArray("messages");

        ObjectNode developerMsg = messages.addObject();
        developerMsg.put("role", "developer");
        developerMsg.put("content", "Answer in Korean");

        ObjectNode userMsg = messages.addObject();
        userMsg.put("role", "user");
        userMsg.put("content", "Hello!");

        HttpEntity<String> req =
                new HttpEntity<>(objectMapper.writeValueAsString(payload));

        ResponseEntity<String> resp =
                gmsRestTemplate.postForEntity(url, req, String.class);

        log.info("\n================ GMS RESPONSE ================");
        log.info(
                objectMapper
                        .readTree(resp.getBody())
                        .toPrettyString()
        );
        log.info("============================================\n");
    }
}