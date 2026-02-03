package com.mandarin.backend.chat.chatbot.service;

import com.mandarin.backend.chat.dto.ChatMessageBroadcastResponse;
import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.entity.ChatMessageType;
import com.mandarin.backend.chat.repository.ChatMessageRepository;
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
    private static final String BOT_NICKNAME = "뽈뽈이";

    private final ChatMessageRepository chatMessageRepository;
    private final UserRepository userRepository;
    private final BaseballAiService baseballAiService;
    public ChatbotMessageServiceImpl(ChatMessageRepository chatMessageRepository, UserRepository userRepository, BaseballAiService baseballAiService) {
        this.chatMessageRepository = chatMessageRepository;
        this.userRepository = userRepository;
        this.baseballAiService = baseballAiService;
    }


    @Override
    @Transactional
    public ChatMessageBroadcastResponse reply(Long roomId, String userQuestion) {
        // 챗봇 유저 조회
        User bot = userRepository.findByNickname(BOT_NICKNAME)
                .orElseThrow(()-> new IllegalStateException("챗봇 유저(뽈뽈이)가 DB에 없습니다.")
        );

        // LLM 호출
        String answer = baseballAiService.answer(userQuestion);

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
