package com.mandarin.backend.chat.repository;

import com.mandarin.backend.chat.entity.ChatRoom;
import com.mandarin.backend.chat.entity.ChatRoomStatus;
import com.mandarin.backend.chat.entity.ChatRoomType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface ChatRoomRepository extends JpaRepository<ChatRoom, Long>{

    // 오픈 채팅방 목록 조회
    List<ChatRoom> findByRoomTypeAndStatus(ChatRoomType roomType, ChatRoomStatus status);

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

    @Query(value = """
    SELECT r.id
    FROM chat_room r
    JOIN chat_room_member m_user ON m_user.room_id = r.id
    JOIN chat_room_member m_bot ON m_bot.room_id = r.id
    JOIN "user" u_bot ON u_bot.user_id = m_bot.user_id
    WHERE r.room_type = 'CHATBOT'
      AND m_user.user_id = :userId
      AND m_user.status = 'APPROVED'
      AND m_bot.status = 'APPROVED'
      AND m_bot.role = 'GUEST'
      AND u_bot.nickname = :botNickname
    ORDER BY r.id DESC
    LIMIT 1
    """, nativeQuery = true)
    Optional<Long> findChatbotRoomIdByUserIdAndBotNickname(
            @Param("userId") Long userId,
            @Param("botNickname") String botNickname
    );


    Optional<ChatRoomType> findRoomTypeById(Long roomId);
}
