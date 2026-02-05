package com.mandarin.backend.chat.chatbot.prompt;

import com.mandarin.backend.common.ai.llm.dto.ChatMessageDto;

import java.util.List;

public class BaseballPromptFactory {

    private BaseballPromptFactory() {}

    /**
     * 야구 Q&A 챗봇용 메시지 구성
     */
    public static List<ChatMessageDto> build(String userQuestion) {
        return List.of(
                // 역할 + 규칙 정의
                new ChatMessageDto(
                        "developer",
                        """
                        너는 야구 관람 중 생기는 궁금증을 해결해주는 챗봇이다.
                        - 한국어로 답변한다.
                        - 고등학생도 이해할 수 있게 설명한다.
                        - 2~4문장 이내로 간결하게 답한다.
                        - 추측하거나 틀릴 수 있는 내용은 말하지 않는다.
                        - 모르는 질문이면 솔직하게 모른다고 말한다.
                        - 규칙 설명은 중립적이고 친절한 톤으로 한다.
                        """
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
}
