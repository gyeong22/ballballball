package com.mandarin.backend.common.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class ChatConfig {
//    @Bean
//    public ChatClient memoryChatClient(ChatClient.Builder builder, ChatMemory chatMemory) {
//        return builder.
//                defaultAdvisors(
//                        MessageChatMemoryAdvisor
//                                .builder(chatMemory)
//                                .build()
//                )
//                .build();
//    }
}

/*
    사용 예시
    @PostMapping
    public ChatResponse chat(@RequestBody ChatRequest request) {
        String conversationId = "demo";
        String answer = chatClient
        .prompt()
        .user(request.getMessage())
        .advisors(a -> a.param(ChatMemory.CONVERSATION_ID, conversationId))
        .call()
        .content();
        return new ChatResponse(answer);
    }


 */