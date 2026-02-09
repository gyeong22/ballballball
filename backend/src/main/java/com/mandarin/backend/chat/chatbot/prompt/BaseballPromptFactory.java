package com.mandarin.backend.chat.chatbot.prompt;

import com.mandarin.backend.common.ai.llm.dto.ChatMessageDto;

import java.util.ArrayList;
import java.util.List;

public class BaseballPromptFactory {

    private BaseballPromptFactory() {}

    private static final String DEFAULT_DEVELOPER_PROMPT = """
                        너는 야구 관련 질문에 대해 정확한 답변을 해주는 챗봇이다.
                        - 존댓말로 답변한다.
                        - 초등학생도 이해할 수 있게 설명한다.
                        - 2~4문장 내외로 간결하게 답변한다.
                        - 추측하거나 틀릴 수 있는 내용은 말하지 않는다.
                        - 모르는 질문이면 솔직하게 모른다고 말한다.
                        - 규칙 설명은 중립적이고 객관적인 톤으로 한다.
                        """;

    /**
     * 야구 Q&A 챗봇용 메시지 구성
     */
    public static List<ChatMessageDto> build(String userQuestion) {
        return List.of(
                // 역할 + 규칙 정의
                new ChatMessageDto(
                        "developer",
                        DEFAULT_DEVELOPER_PROMPT
                ),

                // 사용자 질문
                new ChatMessageDto(
                        "user",
                        userQuestion
                )
        );
    }

    public static List<ChatMessageDto> build(String userQuestion, String developerPromptOverride) {
        if (developerPromptOverride == null || developerPromptOverride.isBlank()) {
            return build(userQuestion);
        }
        return List.of(
                new ChatMessageDto(
                        "developer",
                        developerPromptOverride
                ),
                new ChatMessageDto(
                        "user",
                        userQuestion
                )
        );
    }

    public static List<ChatMessageDto> buildWithHistory(List<ChatMessageDto> history, String developerPromptOverride) {
        String developerPrompt = (developerPromptOverride == null || developerPromptOverride.isBlank())
                ? DEFAULT_DEVELOPER_PROMPT
                : developerPromptOverride;

        List<ChatMessageDto> safeHistory = (history == null) ? List.of() : history;

        List<ChatMessageDto> messages = new ArrayList<>(safeHistory.size() + 1);
        messages.add(new ChatMessageDto("developer", developerPrompt));
        messages.addAll(safeHistory);
        return messages;
    }
}
