package com.mandarin.backend.chat.chatbot.service;

import com.mandarin.backend.chat.chatbot.prompt.BaseballPromptFactory;
import com.mandarin.backend.chat.chatbot.prompt.ChatbotProfile;
import com.mandarin.backend.common.ai.llm.dto.ChatMessageDto;
import com.mandarin.backend.common.ai.llm.service.LlmService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class BaseballAiServiceImpl implements BaseballAiService {

    private final LlmService llmService;

    @Override
    public String answer(String question) {
        if (question == null || question.isBlank()) {
            return "질문을 조금만 더 자세히 적어줄래?";
        }

        List<ChatMessageDto> messages =
                BaseballPromptFactory.build(question);

        String answer;
        try {
            answer = llmService.chat(messages);
        } catch (Exception e) {
            log.warn("[BASEBALL-AI] LLM call failed", e);
            return "지금은 답변을 준비하지 못했어. 잠시 후 다시 물어봐!";
        }

        if (answer == null || answer.isBlank()) {
            return "이 질문에 대해서는 아직 정확한 정보를 찾지 못했어.";
        }

        return answer.trim();
    }


    @Override
    public String answer(String question, String botNickname) {
        String developerPromptOverride = ChatbotProfile.developerPromptOverrideFor(botNickname);
        if (developerPromptOverride == null || developerPromptOverride.isBlank()) {
            return answer(question);
        }
        if (question == null || question.isBlank()) {
            return "Please ask a clear question so I can help.";
        }

        List<ChatMessageDto> messages =
                BaseballPromptFactory.build(question, developerPromptOverride);

        String answer;
        try {
            answer = llmService.chat(messages);
        } catch (Exception e) {
            log.warn("[BASEBALL-AI] LLM call failed", e);
            return "I'm having trouble responding right now. Please try again shortly.";
        }

        if (answer == null || answer.isBlank()) {
            return "I couldn't find a solid answer to that question.";
        }

        return answer.trim();
    }
}
