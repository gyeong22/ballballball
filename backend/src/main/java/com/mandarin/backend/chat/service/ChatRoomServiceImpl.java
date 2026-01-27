package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatRoomListItemProjection;
import com.mandarin.backend.chat.dto.ChatRoomListItemResponse;
import com.mandarin.backend.chat.dto.ChatRoomListResponse;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ChatRoomServiceImpl implements ChatRoomService{

    private final ChatRoomMemberRepository chatRoomMemberRepository;

    public ChatRoomListResponse getMyChatRooms(Long userId, Long cursor, int size) {

        // 1. Repository 호출 (Projection 반환)
        List<ChatRoomListItemProjection> projections;
        if (cursor == null) {
            projections = chatRoomMemberRepository
                    .findChatRoomListFirstPage(userId, size);
        } else {
            projections = chatRoomMemberRepository
                    .findChatRoomListNextPage(userId, cursor, size);
        }

        // 2. Projection → Response DTO(record) 변환
        List<ChatRoomListItemResponse> items = projections.stream()
                .map(ChatRoomListItemResponse::from)
                .toList();

        // 3. cursor 계산 + Response 래핑
        return ChatRoomListResponse.of(items);
    }
}
