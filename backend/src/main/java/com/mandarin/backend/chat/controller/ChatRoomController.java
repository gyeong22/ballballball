package com.mandarin.backend.chat.controller;

import com.mandarin.backend.chat.dto.ChatRoomListResponse;
import com.mandarin.backend.chat.service.ChatRoomService;
import com.mandarin.backend.common.response.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/chat")
public class ChatRoomController {

    private final ChatRoomService chatRoomService;

    @GetMapping
    public ApiResponse<ChatRoomListResponse> myChatRooms(
        @RequestParam(required = false) Long cursor,
        @RequestParam(defaultValue = "30") int size
    ){
        Long userId = 1L; // TODO: 인증 붙이면 제거
        return ApiResponse.success(
                chatRoomService.getMyChatRooms(userId, cursor, size)
        );
    }

}
