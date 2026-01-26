package com.mandarin.backend.chat.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@Entity
@Table(
        name = "chat_room_member",
        uniqueConstraints = {
                @UniqueConstraint(columnNames = {"room_id", "user_id"})
        }
)
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class ChatRoomMember extends BaseEntity {

    @Column(nullable = false)
    private Long roomId;

    @Column(nullable = false)
    private Long userId;

    @Column(length = 20)
    private String role;   // HOST | GUEST

    @Column(nullable = false, length = 20)
    private String status; // PENDING | APPROVED | LEFT

    @Column(nullable = true)
    private Long lastReadMessageId;

    @Column(nullable = false)
    private OffsetDateTime joinedAt;

    private OffsetDateTime leftAt;

}
