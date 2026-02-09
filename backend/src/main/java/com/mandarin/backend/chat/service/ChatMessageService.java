package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatMessageBroadcastResponse;
import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.entity.ChatMessageType;
import com.mandarin.backend.chat.entity.ChatRoom;
import com.mandarin.backend.chat.entity.ChatRoomMember;
import com.mandarin.backend.chat.entity.ChatRoomMemberStatus;
import com.mandarin.backend.chat.repository.ChatMessageRepository;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import com.mandarin.backend.chat.repository.ChatRoomRepository;
import com.mandarin.backend.common.media.MediaAttachmentService;
import com.mandarin.backend.common.s3.S3UrlResolver;
import com.mandarin.backend.notification.dto.NotificationEvent;
import com.mandarin.backend.notification.entity.NotificationType;
import com.mandarin.backend.notification.producer.NotificationProducer;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ChatMessageService {

    // 권한체크
    private final ChatRoomMemberRepository chatRoomMemberRepository;
    private final ChatRoomRepository chatRoomRepository;

    private final ChatMessageRepository chatMessageRepository;
    private final UserRepository userRepository;
    private final MediaAttachmentService mediaAttachmentService;

    // 알람
    private final NotificationProducer notificationProducer;
    private final S3UrlResolver s3UrlResolver;

    // (WS) 메시지 저장만 담당
    @Transactional
    public ChatMessage save(Long roomId, Long senderId, String content) {
        return save(roomId, senderId, ChatMessageType.TEXT, content);
    }

    private ChatMessage save(Long roomId, Long senderId, ChatMessageType type, String content) {
        ChatMessage message = ChatMessage.of(roomId, senderId, type, content);
        return chatMessageRepository.save(message);
    }

    /**
     * (WS) 저장 + 브로드캐스트 응답 DTO 생성
     * - 컨트롤러에서 SimpMessagingTemplate로 뿌릴 payload를 반환
     */
    @Transactional
    public ChatMessageBroadcastResponse saveAndBuildBroadcast(Long roomId, Long senderId, String content, List<String> imageKeys) {
        // 로그인 필수면 여기서 멤버십(APPROVED) 체크
        validateApproved(roomId, senderId);

        boolean hasImages = hasAnyKey(imageKeys);
        ChatMessageType type = hasImages ? ChatMessageType.IMAGE : ChatMessageType.TEXT;
        ChatMessage saved = save(roomId, senderId, type, content);
        if (hasImages) {
            mediaAttachmentService.attachChatImages(saved.getId(), imageKeys);
        }

        // 저장 성공 후 알림 발송
        sendChatNotifications(roomId, senderId, content);


        User user = userRepository.findById(senderId).orElse(null);
        String nickname = (user != null) ? user.getNickname() : null;
        String profileImageUrl = null;
        if (user != null) {
            String key = user.getProfileImageKey();
            profileImageUrl = (key == null || key.isBlank()) ? null : s3UrlResolver.toUrl(key);
        }
        return ChatMessageBroadcastResponse.from(saved, nickname, profileImageUrl);
    }

    // 알림 전송 메서드
    private boolean hasAnyKey(List<String> keys) {
        if (keys == null || keys.isEmpty()) return false;
        for (String key : keys) {
            if (key != null && !key.isBlank()) return true;
        }
        return false;
    }

    private void sendChatNotifications(Long roomId, Long senderId, String content) {
        List<ChatRoomMember> members =
                chatRoomMemberRepository.findAllByRoomIdAndStatus(roomId, ChatRoomMemberStatus.APPROVED);

        // roomId -> companionId 조회 (알림에서 동행 상세로 이동하기 위해)
        Long companionId = chatRoomRepository.findById(roomId)
                .map(ChatRoom::getCompanionId)
                .orElse(roomId); // fallback

        String preview = (content == null || content.isBlank()) ? "새 메시지가 도착했습니다." : content;
        if (preview.length() > 40) preview = preview.substring(0, 40) + "...";

        for (ChatRoomMember member : members) {
            Long receiverId = member.getUserId();
            if (receiverId.equals(senderId)) continue; // 본인 제외

            notificationProducer.send(new NotificationEvent(
                    receiverId,
                    senderId,
                    NotificationType.CHAT_MESSAGE,
                    companionId, // referenceId: companionId를 보내야 프론트에서 정확한 동행으로 이동
                    preview
            ));
        }
    }

    private void validateApproved(Long roomId, Long userId) {
        boolean ok = chatRoomMemberRepository.existsByRoomIdAndUserIdAndStatus(
                roomId, userId, ChatRoomMemberStatus.APPROVED
        );
        if (!ok) throw new AccessDeniedException("채팅방 접근 권한 없음");
    }
}
