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
            return "질문을 조금 더 자세하게 적어줄래?";
        }

        List<ChatMessageDto> messages =
                BaseballPromptFactory.build(question);

        String answer;
        try {
            answer = llmService.chat(messages);
        } catch (Exception e) {
            log.warn("[BASEBALL-AI] LLM call failed", e);
            return "지금은 답변을 준비하지 못했어. 잠시 후 다시 물어줘.";
        }

        if (answer == null || answer.isBlank()) {
            return "이 질문에 대한 정확한 답을 찾지 못했어.";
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
            return "질문을 조금 더 자세하게 적어줄래?";
        }

        List<ChatMessageDto> messages =
                BaseballPromptFactory.build(question, developerPromptOverride);

        String answer;
        try {
            answer = llmService.chat(messages);
        } catch (Exception e) {
            log.warn("[BASEBALL-AI] LLM call failed", e);
            return "지금은 답변을 준비하지 못했어. 잠시 후 다시 물어줘.";
        }

        if (answer == null || answer.isBlank()) {
            return "이 질문에 대한 정확한 답을 찾지 못했어.";
        }

        return answer.trim();
    }

    @Override
    public String answerWithHistory(List<ChatMessageDto> history, String botNickname) {
        String developerPromptOverride = ChatbotProfile.developerPromptOverrideFor(botNickname);

        List<ChatMessageDto> messages = BaseballPromptFactory.buildWithHistory(history, developerPromptOverride);

        String answer;
        try {
            answer = llmService.chat(messages);
        } catch (Exception e) {
            log.warn("[BASEBALL-AI] LLM call failed", e);
            return "지금은 답변을 준비하지 못했어. 잠시 후 다시 물어줘.";
        }

        if (answer == null || answer.isBlank()) {
            return "이 질문에 대한 정확한 답을 찾지 못했어.";
        }

        return answer.trim();
    }
}
