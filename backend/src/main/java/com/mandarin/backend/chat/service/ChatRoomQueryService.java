package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatRoomListItemProjection;
import com.mandarin.backend.chat.dto.ChatRoomListItemResponse;
import com.mandarin.backend.chat.dto.ChatRoomListResponse;
import com.mandarin.backend.chat.entity.ChatRoomMember;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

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

    /**
     * 동행 ID로 채팅방 ID 조회
     * - 로그인한 유저가 해당 채팅방의 멤버인지까지 보장
     */
    @Transactional(readOnly = true)
    public Long getRoomIdByCompanionId(Long companionId, Long userId) {
        return chatRoomMemberRepository
                .findRoomIdByCompanionIdAndUserId(companionId, userId)
                .orElseThrow(() -> new IllegalArgumentException("채팅방을 찾을 수 없습니다."));
    }
}
