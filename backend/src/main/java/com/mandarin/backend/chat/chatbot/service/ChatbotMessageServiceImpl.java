package com.mandarin.backend.chat.chatbot.service;

import com.mandarin.backend.chat.dto.ChatMessageBroadcastResponse;
import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.entity.ChatMessageType;
import com.mandarin.backend.chat.repository.ChatMessageRepository;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/*
roomType이 CHATBOT인지 확인
LLM 호출해서 답변 생성
type=CHATBOT, sender=뽈뽈이로 ChatMessage 저장
broadcast response로 변환해서 반환
실패 시 fallback 저장/반환
 */

@Service
@Slf4j
public class ChatbotMessageServiceImpl implements ChatbotMessageService{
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

        // LLM 호출
        String answer = baseballAiService.answer(userQuestion, bot.getNickname());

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
}
