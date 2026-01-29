package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatRoomListItemProjection;
import com.mandarin.backend.chat.dto.ChatRoomListItemResponse;
import com.mandarin.backend.chat.dto.ChatRoomListResponse;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ChatRoomQueryService {

    private final ChatRoomMemberRepository chatRoomMemberRepository;

    @Transactional(readOnly = true)
    public ChatRoomListResponse getMyChatRooms(Long userId, Long cursor, int size) {

        List<ChatRoomListItemProjection> projections =
                (cursor == null)
                        ? chatRoomMemberRepository.findChatRoomListFirstPage(userId, size)
                        : chatRoomMemberRepository.findChatRoomListNextPage(userId, cursor, size);

        List<ChatRoomListItemResponse> items = projections.stream()
                .map(ChatRoomListItemResponse::from)
                .toList();

        return ChatRoomListResponse.of(items);
    }
}
