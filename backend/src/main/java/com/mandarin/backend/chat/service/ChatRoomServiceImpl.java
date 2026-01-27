package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatRoomListResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ChatRoomServiceImpl implements ChatRoomService {

    private final ChatRoomQueryService chatRoomQueryService;

    @Override
    @Transactional(readOnly = true)
    public ChatRoomListResponse getMyChatRooms(Long userId, Long cursor, int size) {
        return chatRoomQueryService.getMyChatRooms(userId, cursor, size);
    }
}
