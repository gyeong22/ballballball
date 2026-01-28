package com.mandarin.backend.chat.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@Entity
@Table(name = "chat_room")
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class ChatRoom extends BaseEntity {

    @Enumerated(EnumType.STRING)
    @Column(length = 20, nullable = false)
    private ChatRoomType roomType; // DM | GROUP | OPEN

    @Column(length = 255) // 동행명 넣기
    private String title;

    @Column(columnDefinition = "TEXT")
    private String description;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private ChatRoomStatus status; // ACTIVE | CLOSED | DELETED


    @Column(nullable = false, unique = true)
    private Long companionId;


    // 채팅방 생성용 팩토리 메서드
    public static ChatRoom createForCompanion(Long companionId) {
        ChatRoom room = new ChatRoom();
        room.companionId = companionId;
//        room.title = title;
//        room.description = description;
        room.roomType = ChatRoomType.GROUP;
        room.status = ChatRoomStatus.ACTIVE;
        return room;
    }
}
