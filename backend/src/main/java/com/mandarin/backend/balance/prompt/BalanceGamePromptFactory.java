package com.mandarin.backend.balance.prompt;

import com.mandarin.backend.common.ai.llm.dto.ChatMessageDto;
import com.mandarin.backend.kbo.entity.KboPlayer;

import java.util.List;
import java.util.stream.Collectors;

public class BalanceGamePromptFactory {

    private BalanceGamePromptFactory() {
    }

    public static List<ChatMessageDto> build() {
        return build(List.of(), List.of());
    }

    public static List<ChatMessageDto> build(List<KboPlayer> players, List<String> similarQuestions) {
        String playerContext = players == null || players.isEmpty()
                ? "- 사용 가능한 선수 없음"
                : players.stream()
                .map(player -> "- %s번 %s / %s".formatted(
                        player.getBackNumber(),
                        player.getName(),
                        player.getPosition()
                ))
                .collect(Collectors.joining("\n"));

        String similarQuestionContext = similarQuestions == null || similarQuestions.isEmpty()
                ? "- 없음"
                : similarQuestions.stream()
                .map(question -> "- " + question)
                .collect(Collectors.joining("\n"));

        return List.of(
                new ChatMessageDto(
                        "developer",
                        "너는 KBO(한국 프로야구) 팬들을 위한 밸런스 게임 질문을 만드는 전문가이다.\n"
                                + "- KIA 타이거즈 1군 엔트리 기반 밸런스 게임 질문 2개를 생성한다.\n"
                                + "- 반드시 [사용 가능한 선수 목록]에 있는 선수만 언급한다.\n"
                                + "- 목록 밖 선수, 은퇴 선수, 해외 리그 선수는 절대 포함하지 않는다.\n"
                                + "- 선수명을 사용할 때는 목록의 표기와 정확히 일치시킨다.\n"
                                + "- [유사한 기존 질문]과 주제, 선수 조합, 선택지 상황이 겹치지 않게 만든다.\n"
                                + "- 각 질문은 KBO 팬이라면 고민할 만한 재미있는 선택지 2개(option_a, option_b)를 가진다.\n"
                                + "- 질문은 다양한 주제(선수 비교, 상황 선택, 경기 장면, 팬 관점 등)를 다룬다.\n"
                                + "- 선택지는 짧고 명확하게 작성한다 (각 30자 이내).\n"
                                + "- 질문도 간결하게 작성한다 (50자 이내).\n"
                                + "- player_names에는 해당 질문에서 사용한 선수명을 배열로 넣는다.\n"
                                + "- 반드시 아래 JSON 배열 형식으로만 응답한다. 다른 텍스트는 포함하지 않는다.\n\n"
                                + "[사용 가능한 선수 목록]\n"
                                + playerContext
                                + "\n\n[유사한 기존 질문]\n"
                                + similarQuestionContext
                                + "\n\n"
                                + "[\n"
                                + "  {\"question\": \"...\", \"option_a\": \"...\", \"option_b\": \"...\", \"player_names\": [\"...\"]},\n"
                                + "  {\"question\": \"...\", \"option_a\": \"...\", \"option_b\": \"...\", \"player_names\": [\"...\"]}\n"
                                + "]"
                ),
                new ChatMessageDto(
                        "user",
                        "오늘의 KIA 타이거즈 밸런스 게임 질문 2개를 만들어줘."
                )
        );
    }
}
