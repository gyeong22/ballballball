package com.mandarin.backend.chat.service;

import com.mandarin.backend.chat.dto.ChatRoomMemberListItemResponse;
import com.mandarin.backend.chat.dto.ChatRoomMemberListResponse;
import com.mandarin.backend.chat.entity.ChatRoomMember;
import com.mandarin.backend.chat.entity.ChatRoomMemberStatus;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ChatRoomMemberQueryService {

    private final ChatRoomMemberRepository chatRoomMemberRepository;

    @Transactional(readOnly = true)
    public ChatRoomMemberListResponse getApprovedMembers(Long roomId)
    {
        List<ChatRoomMember> rows =

                chatRoomMemberRepository.findAllByRoomIdAndStatus(roomId,
                        ChatRoomMemberStatus.APPROVED);

        List<ChatRoomMemberListItemResponse> items = rows.stream()
                .map(m -> new ChatRoomMemberListItemResponse(
                        m.getUserId(),
                        m.getRole().name(),
                        m.getStatus().name(),
                        m.getLastReadMessageId(),
                        m.getCreatedAt()
                ))
                .toList();

        return ChatRoomMemberListResponse.of(items);
    }
}