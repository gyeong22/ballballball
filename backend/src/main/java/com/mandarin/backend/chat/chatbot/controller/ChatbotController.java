package com.mandarin.backend.chat.chatbot.controller;

import com.mandarin.backend.chat.chatbot.dto.ChatbotListItemResponse;
import com.mandarin.backend.chat.chatbot.prompt.ChatbotProfile;
import com.mandarin.backend.chat.chatbot.service.ChatbotService;
import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.security.principal.UserPrincipal;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/chatbot")
public class ChatbotController {

    private final ChatbotService chatbotService;
    public ChatbotController(ChatbotService chatbotService) {
        this.chatbotService = chatbotService;
    }

    @GetMapping("/room")
    public ApiResponse<Long> getMyChatbotRoom(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestParam(required = false) String bot
    ) {
        Long userId = principal.getUserId();
        Long roomId = chatbotService.getOrCreateRoomId(userId, bot);

        return ApiResponse.success(roomId);
    }

    @GetMapping("/bots")
    public ApiResponse<List<ChatbotListItemResponse>> getBots() {
        List<ChatbotListItemResponse> bots = ChatbotProfile.listBotNicknames()
                .stream()
                .map(nickname -> new ChatbotListItemResponse(nickname, nickname))
                .toList();
        return ApiResponse.success(bots);
    }

}


