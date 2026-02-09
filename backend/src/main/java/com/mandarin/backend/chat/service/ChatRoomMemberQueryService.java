package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatRoomMemberListItemResponse;
import com.mandarin.backend.chat.dto.ChatRoomMemberListResponse;
import com.mandarin.backend.chat.entity.ChatRoomMember;
import com.mandarin.backend.chat.entity.ChatRoomMemberStatus;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import com.mandarin.backend.common.s3.S3UrlResolver;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ChatRoomMemberQueryService {

    private final ChatRoomMemberRepository chatRoomMemberRepository;
    private final UserRepository userRepository;

    private final S3UrlResolver s3UrlResolver;

    @Transactional(readOnly = true)
    public ChatRoomMemberListResponse getApprovedMembers(Long roomId) {
        List<ChatRoomMember> rows =
                chatRoomMemberRepository.findAllByRoomIdAndStatus(
                        roomId,
                        ChatRoomMemberStatus.APPROVED
                );

        List<Long> userIds = rows.stream()
                .map(ChatRoomMember::getUserId)
                .toList();

        Map<Long, User> userMap = userRepository.findAllById(userIds).stream()
                .collect(Collectors.toMap(User::getUserId, Function.identity()));

        List<ChatRoomMemberListItemResponse> items = rows.stream()
                .map(m -> {
                    User user = userMap.get(m.getUserId());
                    String nickname = (user != null) ? user.getNickname() : null;
                    String profileImageUrl = null;
                    if (user != null) {
                        String key = user.getProfileImageKey();
                        profileImageUrl = (key == null || key.isBlank()) ? null : s3UrlResolver.toUrl(key);
                    }
                    return new ChatRoomMemberListItemResponse(
                            m.getUserId(),
                            nickname,
                            profileImageUrl,
                            m.getRole().name(),
                            m.getStatus().name(),
                            m.getLastReadMessageId(),
                            m.getCreatedAt()
                    );
                })
                .toList();

        return ChatRoomMemberListResponse.of(items);
    }
}
