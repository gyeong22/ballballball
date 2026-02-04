package com.mandarin.backend.balance.prompt;

import com.mandarin.backend.common.ai.llm.dto.ChatMessageDto;

import java.util.List;

public class BalanceGamePromptFactory {

    private BalanceGamePromptFactory() {
    }

    public static List<ChatMessageDto> build() {
        return List.of(
                new ChatMessageDto(
                        "developer",
                        "너는 KBO(한국 프로야구) 팬들을 위한 밸런스 게임 질문을 만드는 전문가이다.\n"
                                + "- KBO 관련 밸런스 게임 질문 2개를 생성한다.\n"
                                + "- 반드시 KBO 리그에 현재 소속된 선수만 언급한다.\n"
                                + "- MLB, NPB 등 해외 리그 선수는 절대 포함하지 않는다. (예: 이정후, 김하성, 오타니 등 해외 리그 선수 사용 금지)\n"
                                + "- 각 질문은 KBO 팬이라면 고민할 만한 재미있는 선택지 2개(option_a, option_b)를 가진다.\n"
                                + "- 질문은 다양한 주제(선수 비교, 상황 선택, 팬 문화, 관람 경험 등)를 다룬다.\n"
                                + "- 선택지는 짧고 명확하게 작성한다 (각 30자 이내).\n"
                                + "- 질문도 간결하게 작성한다 (50자 이내).\n"
                                + "- 반드시 아래 JSON 배열 형식으로만 응답한다. 다른 텍스트는 포함하지 않는다.\n\n"
                                + "[\n"
                                + "  {\"question\": \"...\", \"option_a\": \"...\", \"option_b\": \"...\"},\n"
                                + "  {\"question\": \"...\", \"option_a\": \"...\", \"option_b\": \"...\"}\n"
                                + "]"
                ),
                new ChatMessageDto(
                        "user",
                        "오늘의 KBO 밸런스 게임 질문 2개를 만들어줘."
                )
        );
    }
}
