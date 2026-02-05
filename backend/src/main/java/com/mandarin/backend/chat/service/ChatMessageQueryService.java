package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatMessageListItem;
import com.mandarin.backend.chat.dto.ChatMessagePageResponse;
import com.mandarin.backend.chat.entity.ChatMessage;
import com.mandarin.backend.chat.repository.ChatMessageRepository;
import com.mandarin.backend.common.s3.S3UrlResolver;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ChatMessageQueryService {

    private final ChatMessageRepository chatMessageRepository;
    private final UserRepository userRepository;

    private final S3UrlResolver s3UrlResolver;

    /**
     * cursor가 없으면 최신부터 size개
     * cursor가 있으면 cursorId보다 작은 것들 중 최신부터 size개
     * 응답은 화면 편의상 오래된 -> 최신 순으로 정렬해서 반환
     */
    @Transactional(readOnly = true)
    public ChatMessagePageResponse getMessages(Long roomId,
                                               Long userId,
                                               Long cursorId,
                                               int size) {

        List<ChatMessage> rows;

        if (cursorId == null) {
            // 1) 최신 메시지부터 size개
            rows = chatMessageRepository.findByRoomIdOrderByIdDesc(roomId, PageRequest.of(0, size));
        } else {
            // 2) cursor보다 작은 메시지 size개
            rows = chatMessageRepository.findByRoomIdAndIdLessThanOrderByIdDesc(roomId, cursorId, PageRequest.of(0, size));
        }

        // rows는 최신 -> 과거 순(Desc) 이므로, 화면용으로 과거 -> 최신 순으로 뒤집음
        Collections.reverse(rows);

        List<Long> senderIds = rows.stream()
                .map(ChatMessage::getUserId)
                .distinct()
                .toList();

        Map<Long, User> userMap = userRepository.findAllById(senderIds).stream()
                .collect(Collectors.toMap(User::getUserId, Function.identity()));

        List<ChatMessageListItem> items = rows.stream()
                .map(m -> {
                    User user = userMap.get(m.getUserId());
                    String nickname = (user != null) ? user.getNickname() : null;
                    String profileImageUrl = null;
                    if (user != null) {
                        String key = user.getProfileImageKey();
                        profileImageUrl = (key == null || key.isBlank()) ? null : s3UrlResolver.toUrl(key);
                    }
                    return ChatMessageListItem.builder()
                            .messageId(m.getId())
                            .senderId(m.getUserId())
                            .nickname(nickname)
                            .profileImageUrl(profileImageUrl)
                            .content(m.getContent())
                            .type(m.getType().name())
                            .createdAt(m.getCreatedAt())
                            .build();
                })
                .toList();

        // nextCursor: 다음 호출에서 "이 값보다 작은 id"를 가져오면 됨
        // rows를 reverse 했으니, items의 첫 번째가 가장 오래된 메시지
        Long nextCursor = rows.isEmpty() ? null : rows.get(0).getId();

        return ChatMessagePageResponse.builder()
                .items(items)
                .nextCursor(nextCursor)
                .build();
    }
}
