package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatRoomListResponse;
import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.entity.ChatRoom;
import com.mandarin.backend.chat.entity.ChatRoomMember;
import com.mandarin.backend.chat.repository.ChatMessageRepository;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import com.mandarin.backend.chat.repository.ChatRoomRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ChatRoomService {

    private final ChatRoomQueryService chatRoomQueryService;
    private final ChatRoomRepository chatRoomRepository;
    private final ChatRoomMemberRepository chatRoomMemberRepository;
    private final ChatMessageRepository chatMessageRepository;


    @Transactional(readOnly = true)
    public ChatRoomListResponse getMyChatRooms(Long userId, Long cursor, int size) {
        return chatRoomQueryService.getMyChatRooms(userId, cursor, size);
    }


    @Transactional
    public Long createCompanionChatRoom(Long companionId, Long hostUserId) {
        var existingRoom = chatRoomRepository.findByCompanionId(companionId);
        if (existingRoom.isPresent()) {
            Long roomId = existingRoom.get().getId();
            var existingMember = chatRoomMemberRepository.findByRoomIdAndUserId(roomId, hostUserId);
            if (existingMember.isEmpty()) {
                ChatRoomMember member = ChatRoomMember.guest(roomId, hostUserId);
                chatRoomMemberRepository.save(member);
            } else {
                ChatRoomMember member = existingMember.get();
                if (member.getStatus() != com.mandarin.backend.chat.entity.ChatRoomMemberStatus.APPROVED) {
                    member.approve();
                    chatRoomMemberRepository.save(member);
                }
            }
            return roomId;
        }

        ChatRoom room = ChatRoom.createForCompanion(companionId);
        chatRoomRepository.save(room);

        ChatRoomMember host = ChatRoomMember.host(room.getId(), hostUserId);
        chatRoomMemberRepository.save(host);

        return room.getId();
    }

    @Transactional
    public void markRead(Long roomId, Long userId, Long lastReadMessageId) {
        // 1) 멤버십/권한 체크
        chatRoomMemberRepository.findByRoomIdAndUserId(roomId, userId)
                .orElseThrow(() -> new IllegalArgumentException("not a member"));

        // 2) lastReadMessageId가 없으면 최신 메시지 id로 세팅
        Long targetId = lastReadMessageId;
        if (targetId == null) {
            ChatMessage latest = chatMessageRepository.findTop1ByRoomIdOrderByIdDesc(roomId);
            if (latest == null) return; // 메시지가 없으면 읽음 처리할 필요 없음
            targetId = latest.getId();
        }

        // 3) last_read_message_id 업데이트 (이미 더 큰 값이면 갱신 안 함)
        chatRoomMemberRepository.updateLastReadMessageId(roomId, userId, targetId);
    }
}
