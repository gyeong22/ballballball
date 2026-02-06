package com.mandarin.backend.chat.chatbot.service;

import com.mandarin.backend.chat.dto.ChatMessageBroadcastResponse;
import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.entity.ChatMessageType;
import com.mandarin.backend.chat.repository.ChatMessageRepository;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import com.mandarin.backend.common.ai.llm.dto.ChatMessageDto;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@Service
@Slf4j
public class ChatbotMessageServiceImpl implements ChatbotMessageService{
    private static final int HISTORY_LIMIT = 50;

    private final ChatMessageRepository chatMessageRepository;
    private final UserRepository userRepository;
    private final ChatRoomMemberRepository chatRoomMemberRepository;
    private final BaseballAiService baseballAiService;

    public ChatbotMessageServiceImpl(
            ChatMessageRepository chatMessageRepository,
            UserRepository userRepository,
            ChatRoomMemberRepository chatRoomMemberRepository,
            BaseballAiService baseballAiService
    ) {
        this.chatMessageRepository = chatMessageRepository;
        this.userRepository = userRepository;
        this.chatRoomMemberRepository = chatRoomMemberRepository;
        this.baseballAiService = baseballAiService;
    }


    @Override
    @Transactional
    public ChatMessageBroadcastResponse reply(Long roomId, String userQuestion) {
        Long botUserId = chatRoomMemberRepository.findChatbotBotUserIdByRoomId(roomId)
                .orElseThrow(() -> new IllegalStateException("챗봇 유저를 찾을 수 없습니다."));
        User bot = userRepository.findById(botUserId)
                .orElseThrow(() -> new IllegalStateException("챗봇 유저가 DB에 없습니다."));

        List<ChatMessageDto> history = loadHistory(roomId, userQuestion);

        // LLM 호출
        String answer = baseballAiService.answerWithHistory(history, bot.getNickname());

        // 챗봇 메시지 저장
        ChatMessage botMessage = ChatMessage.of(
                roomId,
                bot.getUserId(),
                ChatMessageType.CHATBOT,
                answer
        );

        ChatMessage saved = chatMessageRepository.save(botMessage);

        // DTO로 변환
        return ChatMessageBroadcastResponse.from(
                saved,
                bot.getNickname(),
                bot.getProfileImageKey()
        );

    }

    private List<ChatMessageDto> loadHistory(Long roomId, String userQuestion) {
        List<ChatMessage> rows =
                chatMessageRepository.findByRoomIdOrderByIdDesc(roomId, PageRequest.of(0, HISTORY_LIMIT));

        if (rows == null || rows.isEmpty()) {
            List<ChatMessageDto> fallback = new ArrayList<>(1);
            if (userQuestion != null && !userQuestion.isBlank()) {
                fallback.add(new ChatMessageDto("user", userQuestion));
            }
            return fallback;
        }

        Collections.reverse(rows);
        List<ChatMessageDto> history = new ArrayList<>(rows.size());
        for (ChatMessage row : rows) {
            if (row.getContent() == null || row.getContent().isBlank()) {
                continue;
            }
            if (row.getType() == ChatMessageType.CHATBOT) {
                history.add(new ChatMessageDto("assistant", row.getContent()));
            } else if (row.getType() == ChatMessageType.TEXT) {
                history.add(new ChatMessageDto("user", row.getContent()));
            }
        }

        if (userQuestion != null && !userQuestion.isBlank() && !isLastUserMessage(history, userQuestion)) {
            history.add(new ChatMessageDto("user", userQuestion));
        }

        return history;
    }

    private boolean isLastUserMessage(List<ChatMessageDto> history, String userQuestion) {
        for (int i = history.size() - 1; i >= 0; i--) {
            ChatMessageDto message = history.get(i);
            if ("user".equals(message.getRole())) {
                return userQuestion.equals(message.getContent());
            }
        }
        return false;
    }
}
