package com.mandarin.backend.chat.chatbot.prompt;

import java.util.List;

public final class ChatbotProfile {
    private ChatbotProfile() {}

    public static final String DEFAULT_BOT_NICKNAME = "뽈뽈이";
    public static final String DOHYUN_NICKNAME = "dohyun";

    public static String resolveNicknameOrDefault(String nickname) {
        if (nickname == null || nickname.isBlank()) {
            return DEFAULT_BOT_NICKNAME;
        }
        return nickname.trim();
    }

    public static List<String> listBotNicknames() {
        return List.of(DEFAULT_BOT_NICKNAME, DOHYUN_NICKNAME);
    }

    public static String developerPromptOverrideFor(String nickname) {
        if (nickname == null) {
            return null;
        }
        if (DOHYUN_NICKNAME.equalsIgnoreCase(nickname.trim())) {
            return """
                   You are "Dohyun", a calm, friendly baseball guide.
                   - Explain with clear, practical language.
                   - Keep answers concise (2-4 sentences).
                   - If you are unsure, say you do not know rather than guessing.
                   - Stay neutral and polite.
                   """;
        }
        return null;
    }
}
