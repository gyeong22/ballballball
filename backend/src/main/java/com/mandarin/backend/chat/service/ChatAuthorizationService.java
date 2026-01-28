package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.entity.ChatRoomMemberStatus;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.AuthorizationServiceException;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class ChatAuthorizationService {
    private final ChatRoomMemberRepository chatRoomMemberRepository;

    public void validateApprovedMember(Long roomId, Long userId) {
        boolean ok = chatRoomMemberRepository.existsByRoomIdAndUserIdAndStatus(
                roomId, userId, ChatRoomMemberStatus.APPROVED
        );
        if (!ok) throw new AuthorizationServiceException("채팅방 접근 권한이 없습니다.");
    }
}
