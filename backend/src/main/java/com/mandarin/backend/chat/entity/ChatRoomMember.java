package com.mandarin.backend.chat.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@Getter
@Entity
@Table(
    name = "chat_room_member",
    uniqueConstraints = {
            @UniqueConstraint(columnNames = {"room_id", "user_id"})
    },
    indexes = {
        @Index(name="idx_chat_room_member_room_id", columnList="room_id"),
        @Index(name="idx_chat_room_member_user_id", columnList="user_id"),
            @Index(name="idx_chat_room_member_user_status", columnList="user_id, status"),
            @Index(name="idx_chat_room_member_room_status", columnList="room_id, status")
    }
)
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class ChatRoomMember extends BaseEntity {

    @Column(name = "room_id", nullable = false)
    private Long roomId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Enumerated(EnumType.STRING)
    @Column(length = 20, nullable = false)
    private ChatRole role;   // HOST | GUEST

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private ChatRoomMemberStatus status; // PENDING | APPROVED | LEFT

    @Column(name="last_read_message_id")
    private Long lastReadMessageId;

    @Column(name="left_at")
    private OffsetDateTime leftAt;

    // 호스트 참여
    // - 자동 참여
    public static ChatRoomMember host(Long roomId, Long userId) {
        ChatRoomMember member = new ChatRoomMember();
        member.roomId = roomId;
        member.userId = userId;
        member.role = ChatRole.HOST;
        member.status = ChatRoomMemberStatus.APPROVED;
        return member;
    }

    public static ChatRoomMember guest(Long roomId, Long userId) {
        if (roomId == null || userId == null) {
            throw new IllegalArgumentException("roomId, userId must not be null");
        }
        ChatRoomMember member = new ChatRoomMember();
        member.roomId = roomId;
        member.userId = userId;
        member.role = ChatRole.GUEST;
        member.status = ChatRoomMemberStatus.APPROVED;
        return member;
    }

    // 유저 참여
    // - 데이터 생성 (가입 요청) 시 PENDING으로 대기
    public static ChatRoomMember join(Long roomId, Long userId, ChatRole role) {
        if (roomId == null || userId == null || role == null) {
            throw new IllegalArgumentException("roomId, userId, role must not be null");
        }
        ChatRoomMember member = new ChatRoomMember();
        member.roomId = roomId;
        member.userId = userId;
        member.role = role;
        member.status = ChatRoomMemberStatus.PENDING; // "가입 요청" 모델이면
        return member;
    }

    // 전이 메서드
    // leftAt가 status= LEFT인 경우 세팅되도록 하기 위함
    public void leave(OffsetDateTime leftAt) {
        this.status = ChatRoomMemberStatus.LEFT;
        this.leftAt = (leftAt != null) ? leftAt : OffsetDateTime.now();
    }

    public void approve() {
        this.status = ChatRoomMemberStatus.APPROVED;
        this.leftAt = null;
    }

}
