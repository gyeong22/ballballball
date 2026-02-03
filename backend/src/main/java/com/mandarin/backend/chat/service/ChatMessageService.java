package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatMessageBroadcastResponse;
import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.entity.ChatMessageType;
import com.mandarin.backend.chat.entity.ChatRoomMemberStatus;
import com.mandarin.backend.chat.repository.ChatMessageRepository;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ChatMessageService {

    // 권한체크
    private final ChatRoomMemberRepository chatRoomMemberRepository;

    private final ChatMessageRepository chatMessageRepository;
    private final UserRepository userRepository;

    // (WS) 메시지 저장만 담당
    @Transactional
    public ChatMessage save(Long roomId, Long senderId, String content) {
        ChatMessage message = ChatMessage.of(roomId, senderId, ChatMessageType.TEXT, content);
        return chatMessageRepository.save(message);
    }

    /**
     * (WS) 저장 + 브로드캐스트 응답 DTO 생성
     * - 컨트롤러에서 SimpMessagingTemplate로 뿌릴 payload를 반환
     */
    @Transactional
    public ChatMessageBroadcastResponse saveAndBuildBroadcast(Long roomId, Long senderId, String content) {
        // 로그인 필수면 여기서 멤버십(APPROVED) 체크
        validateApproved(roomId, senderId);

        ChatMessage saved = save(roomId, senderId, content);

        User user = userRepository.findById(senderId).orElse(null);
        String nickname = (user != null) ? user.getNickname() : null;
        String profileImageUrl = (user != null) ? user.getProfileImageKey() : null;
        return ChatMessageBroadcastResponse.from(saved, nickname, profileImageUrl);
    }

     private void validateApproved(Long roomId, Long userId) {
         boolean ok = chatRoomMemberRepository.existsByRoomIdAndUserIdAndStatus(roomId, userId, ChatRoomMemberStatus.APPROVED);
         if (!ok) throw new AccessDeniedException("채팅방 접근 권한 없음");
     }
}
