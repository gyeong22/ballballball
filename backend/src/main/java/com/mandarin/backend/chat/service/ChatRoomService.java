package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatRoomListResponse;

public interface ChatRoomService {

    public ChatRoomListResponse getMyChatRooms(Long userId, Long cursor, int size);
}
