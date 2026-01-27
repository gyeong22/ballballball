package com.mandarin.backend.chat.controller;

import com.mandarin.backend.chat.dto.ChatRoomListResponse;
import com.mandarin.backend.chat.service.ChatRoomService;
import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.security.principal.UserPrincipal;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.parameters.P;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/chat")
public class ChatRoomController {

    private final ChatRoomService chatRoomService;

    @GetMapping("/rooms")
    public ApiResponse<ChatRoomListResponse> myChatRooms(
        @AuthenticationPrincipal UserPrincipal principal,
        @RequestParam(required = false) Long cursor,
        @RequestParam(defaultValue = "30") int size
    ){

        // 테스트 로그

        if (principal == null) {
            log.info("[CHAT] principal = null");
        } else {
            log.info("[CHAT] principal class = {}", principal.getClass());
            log.info("[CHAT] principal value = {}", principal);
        }

        Long userId = 1L; // TODO: 인증 붙이면 제거 (테스트용)

        if(principal instanceof UserPrincipal){
            userId = ((UserPrincipal) principal).getUserId();

        }

        log.info("[CHAT] resolved userId = {}", userId);

        // null 체크만 fallback
//        Long userId = (principal != null) ? principal.getUserId() : 1L;
        return ApiResponse.success(
                chatRoomService.getMyChatRooms(userId, cursor, size)
        );
    }

}
