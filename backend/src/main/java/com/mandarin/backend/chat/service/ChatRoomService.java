package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatRoomListResponse;
import com.mandarin.backend.chat.dto.OpenChatRoomResponse;
import com.mandarin.backend.chat.entity.*;
import com.mandarin.backend.chat.repository.ChatMessageRepository;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import com.mandarin.backend.chat.repository.ChatRoomRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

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

    /**
     * 오픈 채팅방 생성
     */
    @Transactional
    public Long createOpenChatRoom(String title, String description) {
        ChatRoom room = ChatRoom.createForOpen(title, description);
        chatRoomRepository.save(room);
        return room.getId();
    }

    /**
     * 오픈 채팅방 참여 - 누구나 바로 입장 가능
     */
    @Transactional
    public void joinOpenChatRoom(Long roomId, Long userId) {
        // 1) 채팅방 존재 및 OPEN 타입 검증
        ChatRoom room = chatRoomRepository.findById(roomId)
                .orElseThrow(() -> new IllegalArgumentException("채팅방을 찾을 수 없습니다."));

        if (room.getRoomType() != ChatRoomType.OPEN) {
            throw new IllegalArgumentException("오픈 채팅방이 아닙니다.");
        }

        // 2) 이미 멤버인지 확인
        var existingMember = chatRoomMemberRepository.findByRoomIdAndUserId(roomId, userId);
        if (existingMember.isPresent()) {
            ChatRoomMember member = existingMember.get();
            if (member.getStatus() == ChatRoomMemberStatus.LEFT) {
                member.approve(); // 재입장
                chatRoomMemberRepository.save(member);
            }
            return; // 이미 참여 중
        }

        // 3) 새 멤버로 추가 (바로 APPROVED)
        ChatRoomMember member = ChatRoomMember.guest(roomId, userId);
        chatRoomMemberRepository.save(member);
    }

    /**
     * 오픈 채팅방 목록 조회
     */
    @Transactional(readOnly = true)
    public List<OpenChatRoomResponse> getOpenChatRooms() {
        return chatRoomRepository
                .findByRoomTypeAndStatus(ChatRoomType.OPEN, ChatRoomStatus.ACTIVE)
                .stream()
                .map(room -> new OpenChatRoomResponse(
                        room.getId(),
                        room.getTitle(),
                        room.getDescription()
                ))
                .toList();
    }

    /**
     * 메인 오픈 채팅방 조회 (유일한 오픈채팅방)
     */
    @Transactional(readOnly = true)
    public OpenChatRoomResponse getMainOpenChatRoom() {
        return chatRoomRepository
                .findByRoomTypeAndStatus(ChatRoomType.OPEN, ChatRoomStatus.ACTIVE)
                .stream()
                .findFirst()
                .map(room -> new OpenChatRoomResponse(
                        room.getId(),
                        room.getTitle(),
                        room.getDescription()
                ))
                .orElse(null);
    }
}
