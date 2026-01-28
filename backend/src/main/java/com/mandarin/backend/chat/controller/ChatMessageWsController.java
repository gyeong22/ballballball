package com.mandarin.backend.chat.controller;

import com.mandarin.backend.chat.dto.ChatMessageBroadcastResponse;
import com.mandarin.backend.chat.dto.ChatSendRequest;
import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.service.ChatMessageService;
import com.mandarin.backend.security.util.PrincipalUtils;
import lombok.RequiredArgsConstructor;
import org.springframework.messaging.handler.annotation.DestinationVariable;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.Payload;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Controller;

import java.security.Principal;

@Controller
@RequiredArgsConstructor
public class ChatMessageWsController {

    private final SimpMessagingTemplate messagingTemplate;
    private final ChatMessageService chatMessageService;

    @MessageMapping("/chat/rooms/{roomId}/messages")
    public void send(
            @DestinationVariable Long roomId,
            @Payload ChatSendRequest request,
            Principal principal
    ) {
        Long userId = PrincipalUtils.requireUserPrincipal(principal).getUserId();

        ChatMessageBroadcastResponse response =
                chatMessageService.saveAndBuildBroadcast(roomId, userId, request.getContent());

        messagingTemplate.convertAndSend("/topic/chat/rooms/" + roomId, response);
    }
}
