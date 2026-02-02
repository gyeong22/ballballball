package com.mandarin.backend.chat.repository;

import com.mandarin.backend.chat.entity.ChatRoom;
import com.mandarin.backend.chat.entity.ChatRoomStatus;
import com.mandarin.backend.chat.entity.ChatRoomType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Optional;

public interface ChatRoomRepository extends JpaRepository<ChatRoom, Long>{

    boolean existsByIdAndStatus(Long roomId, ChatRoomStatus status);
    Optional<ChatRoom> findByCompanionId(Long companionId);

    @Query(value = """
    SELECT r.id
    FROM chat_room r
    JOIN chat_room_member m ON m.room_id = r.id
    WHERE r.room_type = 'CHATBOT'
      AND m.user_id = :userId
      AND m.status = 'APPROVED'
    ORDER BY r.id DESC
    LIMIT 1
    """, nativeQuery = true)
    Optional<Long> findChatbotRoomIdByUserId(@Param("userId") Long userId);


    Optional<ChatRoomType> findRoomTypeById(Long roomId);
}
