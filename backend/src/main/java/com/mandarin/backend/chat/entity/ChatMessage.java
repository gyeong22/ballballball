package com.mandarin.backend.chat.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@Entity
@Table(
        name = "chat_message",
        indexes = {
                @Index(name="idx_chat_message_room_id_id", columnList = "room_id, id")
        }
)
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class ChatMessage extends BaseEntity {

    @Column(name = "room_id", nullable = false)
    private Long roomId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Enumerated(EnumType.STRING)
    @Column(length = 20, nullable = false)
    private ChatMessageType type;

    @Column(columnDefinition = "TEXT")
    private String content;

    public static ChatMessage of(Long roomId, Long userId, ChatMessageType type, String content) {
        ChatMessage m = new ChatMessage();
        m.roomId = roomId;
        m.userId = userId;
        m.type = type;
        m.content = content;
        return m;
    }
}
