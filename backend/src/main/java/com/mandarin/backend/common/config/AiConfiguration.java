package com.mandarin.backend.common.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

//@Configuration
public class AiConfiguration {
    @Value("${gms.api-key}")
    private String apiKey;
    /*
    @Bean
    public ChatModel customChatModel() {

        // 1. low level api 클라이언트
        Client client = Client.builder().apiKey(apiKey).build();

        // 2. 필요한 옵션 재정의
        var options = GoogleGenAiChatOptions.builder().model("gemini-2.0-flash"
        .temperature(0.7).maxOutputTokens(1000).build();

        // 3. 모델 생성
        GoogleGenAiChatModel model = GoogleGenAiChatModel.builder().genAiClient(client)
        .defaultOptions(options).build();

        return model;
    }
    */
}
