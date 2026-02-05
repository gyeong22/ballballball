package com.mandarin.backend.chat.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.AttributeOverride;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(name = "chat_message_image")
@AttributeOverride(name = "id", column = @Column(name = "chat_image_id"))
public class ChatMessageImage extends BaseEntity {

    @Column(name = "message_id", nullable = false)
    private Long messageId;

    @Column(name = "image_key", nullable = false)
    private String imageKey;

    public static ChatMessageImage of(Long messageId, String imageKey) {
        ChatMessageImage m = new ChatMessageImage();
        m.messageId = messageId;
        m.imageKey = imageKey;
        return m;
    }
}
