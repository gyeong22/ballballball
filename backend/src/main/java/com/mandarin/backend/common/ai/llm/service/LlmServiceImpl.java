package com.mandarin.backend.common.ai.llm.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.mandarin.backend.common.ai.llm.dto.ChatCompletionRequest;
import com.mandarin.backend.common.ai.llm.dto.ChatMessageDto;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.List;

@Service
@Slf4j
public class LlmServiceImpl implements LlmService{

    @Qualifier("openAiRestTemplate")
    private final RestTemplate openAiRestTemplate;
    private final ObjectMapper objectMapper;
    public LlmServiceImpl(@Qualifier("openAiRestTemplate") RestTemplate openAiRestTemplate, ObjectMapper objectMapper) {
        this.openAiRestTemplate = openAiRestTemplate;
        this.objectMapper = objectMapper;
    }

    @Value("${openai.base-url}")
    private String baseUrl;

    @Value("${openai.chat-model}")
    private String modelName;


    @Override
    public String chat(List<ChatMessageDto> messages) {
        return callOpenAiChatCompletions(messages);
    }

    private String callOpenAiChatCompletions(List<ChatMessageDto> messages) {
        String endpoint = baseUrl.endsWith("/")
                ? baseUrl + "chat/completions"
                : baseUrl + "/chat/completions";

        ChatCompletionRequest payload = new ChatCompletionRequest(modelName, messages);

        try {
            log.info("[LLM][REQ] endpoint={}, payload={}", endpoint, objectMapper.writeValueAsString(payload));
        } catch (Exception e) {
            log.warn("[LLM] request logging failed", e);
        }

        HttpEntity<ChatCompletionRequest> entity = new HttpEntity<>(payload);

        ResponseEntity<String> response =
                openAiRestTemplate.postForEntity(endpoint, entity, String.class);

        if (!response.getStatusCode().is2xxSuccessful() || response.getBody() == null) {
            throw new IllegalStateException("LLM API failed. status=" + response.getStatusCode());
        }

        try {
            JsonNode root = objectMapper.readTree(response.getBody());

            JsonNode contentNode = root.path("choices").get(0).path("message").path("content");
            if (contentNode.isMissingNode() || contentNode.asText().isBlank()) {
                return "";
            }
            return contentNode.asText().trim();

        } catch (Exception e) {
            log.warn("[LLM] response parse failed. raw={}", response.getBody(), e);
            return "";
        }
    }
}
