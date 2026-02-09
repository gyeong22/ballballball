package com.mandarin.backend.chat.controller;

import com.mandarin.backend.chat.chatbot.service.ChatbotMessageService;
import com.mandarin.backend.chat.dto.ChatMessageBroadcastResponse;
import com.mandarin.backend.chat.dto.ChatSendRequest;
import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.entity.ChatRoomType;
import com.mandarin.backend.chat.repository.ChatRoomRepository;
import com.mandarin.backend.chat.service.ChatMessageService;
import com.mandarin.backend.security.util.PrincipalUtils;
import lombok.RequiredArgsConstructor;
import org.springframework.messaging.handler.annotation.DestinationVariable;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.Payload;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Controller;
import lombok.extern.slf4j.Slf4j;

import java.security.Principal;

import static reactor.netty.http.HttpConnectionLiveness.log;

@Controller
@RequiredArgsConstructor
@Slf4j
public class ChatMessageWsController {

    private final SimpMessagingTemplate messagingTemplate;
    private final ChatMessageService chatMessageService;

    private final ChatbotMessageService chatbotMessageService;
    private final ChatRoomRepository chatRoomRepository;

    @MessageMapping("/chat/rooms/{roomId}/messages")
    public void send(
            @DestinationVariable Long roomId,
            @Payload ChatSendRequest request,
            Principal principal
    ) {
        log.info("[WS] SEND roomId={}, principal={}", roomId, principal);
        Long userId = PrincipalUtils.requireUserPrincipal(principal).getUserId();

        ChatMessageBroadcastResponse response =
                chatMessageService.saveAndBuildBroadcast(roomId, userId, request.getContent(), request.getImageKeys());

        messagingTemplate.convertAndSend("/topic/chat/rooms/" + roomId, response);



        // 챗봇방일 경우 AI 응답 생성
        boolean isChatbotRoom = chatRoomRepository
                .findById(roomId)
                .map(room -> room.getRoomType() == ChatRoomType.CHATBOT)
                .orElse(false);

        if(!isChatbotRoom) {
            return; // 일반 채팅방이면 xxxx
        }
        // 챗봇 답변 생성 + 저장
        ChatMessageBroadcastResponse botResponse = chatbotMessageService.reply(roomId, request.getContent());
        // 챗봇 메시지 브로드캐스트
        messagingTemplate.convertAndSend( "/topic/chat/rooms/" + roomId, botResponse);

    }
}
