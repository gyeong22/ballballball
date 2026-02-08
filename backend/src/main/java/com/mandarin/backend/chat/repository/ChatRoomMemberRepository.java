package com.mandarin.backend.chat.repository;

import com.mandarin.backend.chat.dto.ChatRoomListItemProjection;
import com.mandarin.backend.chat.entity.ChatRoomMember;
import com.mandarin.backend.chat.entity.ChatRoomMemberStatus;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

/**
 * 구현 내용
 * - 이 유저가 이 방 멤버인지 체크
 * - 멤버 정보 (상태/역할/마지막 읽은 메시지 id) 조회
 * - 방의 멤버 목록 조회
 * - 나가기(LEFT) 처리할 멤버 row 조회
 */
public interface ChatRoomMemberRepository extends JpaRepository<ChatRoomMember, Long> {

    // 내 방 목록: APPROVED만
    List<ChatRoomMember> findByUserIdAndStatus(Long userId, ChatRoomMemberStatus status);

    // 1) 방-유저로 멤버 단건 조회
    Optional<ChatRoomMember> findByRoomIdAndUserId(Long roomId, Long userId);

    // 2) 특정 상태인 멤버 존재 여부 (권한/가입여부 체크)
    boolean existsByRoomIdAndUserIdAndStatus(Long roomId, Long userId, ChatRoomMemberStatus status);

    // 3) 방의 멤버 목록 조회
    List<ChatRoomMember> findAllByRoomIdAndStatus(Long roomId, ChatRoomMemberStatus status);

    // 4. 유저가 속한 방 목록 조회 (내 채팅방 목록 만들 때)
    List<ChatRoomMember> findAllByUserIdAndStatus(Long userId, ChatRoomMemberStatus status);

    // 5. 유저가 속한 방 목록 조회
    /**
     * 채팅방 목록 - 첫 페이지
     * 정렬: 마지막 메시지 최신순 (없으면 뒤로)
     */
    @Query(value = """
      SELECT
          cr.id AS roomId,
          cr.room_type AS roomType,
          cr.title AS title,
          cr.status AS roomStatus,
          crm.last_read_message_id AS lastReadMessageId,

          lm.id AS lastMessageId,
          lm.user_id AS lastMessageUserId,
          lu.nickname AS lastMessageUserNickname,
          lu.profile_image_url AS lastMessageUserProfileImageUrl,
          lm.type AS lastMessageType,
          lm.content AS lastMessageContent,
          lm.created_at AS lastMessageCreatedAt,

          uc.unread_count AS unreadCount,

          cr.companion_id AS companionId,
          c.title AS companionTitle,
          mc.member_count AS memberCount,
          c.max_participants AS maxParticipants
      FROM chat_room_member crm
      JOIN chat_room cr
        ON cr.id = crm.room_id
      LEFT JOIN companions c
        ON c.companion_id = cr.companion_id
      LEFT JOIN LATERAL (
          SELECT COUNT(*)::int AS member_count
          FROM companion_participant cp
          WHERE cp.companion_id = cr.companion_id
            AND cp.status = 'ACTIVE'
      ) mc ON TRUE
      LEFT JOIN LATERAL (
          SELECT m.id, m.user_id, m.type, m.content, m.created_at
          FROM chat_message m
          WHERE m.room_id = cr.id
          ORDER BY m.id DESC
          LIMIT 1
      ) lm ON TRUE
      LEFT JOIN "user" lu
        ON lu.user_id = lm.user_id
      LEFT JOIN LATERAL (
          SELECT COUNT(*)::bigint AS unread_count
          FROM chat_message um
          WHERE um.room_id = cr.id
            AND um.user_id <> :userId
            AND um.id > COALESCE(crm.last_read_message_id, 0)
      ) uc ON TRUE
      WHERE crm.user_id = :userId
        AND crm.status = 'APPROVED'
        AND cr.status <> 'DELETED'
      ORDER BY lm.id DESC NULLS LAST, cr.id DESC
      LIMIT :size
      """, nativeQuery = true)
    List<ChatRoomListItemProjection> findChatRoomListFirstPage(
            @Param("userId") Long userId,
            @Param("size") int size
    );

    /**
     * 채팅방 목록 - 커서 기반 다음 페이지
     * cursorLastMessageId 보다 "작은" 마지막 메시지를 가진 방들만 가져옴
     *
     * 주의: lastMessage가 없는 방(NULL)은 커서 페이지에서 제외됨(보통 UX상 문제 없음).
     * lastMessage 없는 방도 페이지에 포함하고 싶으면 별도 정책/쿼리 필요.
     */
    @Query(value = """
      SELECT
          cr.id AS roomId,
          cr.room_type AS roomType,
          cr.title AS title,
          cr.status AS roomStatus,
          crm.last_read_message_id AS lastReadMessageId,

          lm.id AS lastMessageId,
          lm.user_id AS lastMessageUserId,
          lu.nickname AS lastMessageUserNickname,
          lu.profile_image_url AS lastMessageUserProfileImageUrl,
          lm.type AS lastMessageType,
          lm.content AS lastMessageContent,
          lm.created_at AS lastMessageCreatedAt,

          uc.unread_count AS unreadCount,

          cr.companion_id AS companionId,
          c.title AS companionTitle,
          mc.member_count AS memberCount,
          c.max_participants AS maxParticipants
      FROM chat_room_member crm
      JOIN chat_room cr
        ON cr.id = crm.room_id
      LEFT JOIN companions c
        ON c.companion_id = cr.companion_id
      LEFT JOIN LATERAL (
          SELECT COUNT(*)::int AS member_count
          FROM companion_participant cp
          WHERE cp.companion_id = cr.companion_id
            AND cp.status = 'ACTIVE'
      ) mc ON TRUE
      LEFT JOIN LATERAL (
          SELECT m.id, m.user_id, m.type, m.content, m.created_at
          FROM chat_message m
          WHERE m.room_id = cr.id
          ORDER BY m.id DESC
          LIMIT 1
      ) lm ON TRUE
      LEFT JOIN "user" lu
        ON lu.user_id = lm.user_id
      LEFT JOIN LATERAL (
          SELECT COUNT(*)::bigint AS unread_count
          FROM chat_message um
          WHERE um.room_id = cr.id
            AND um.user_id <> :userId
            AND um.id > COALESCE(crm.last_read_message_id, 0)
      ) uc ON TRUE
      WHERE crm.user_id = :userId
        AND crm.status = 'APPROVED'
        AND cr.status <> 'DELETED'
        AND lm.id IS NOT NULL
        AND lm.id < :cursorLastMessageId
      ORDER BY lm.id DESC, cr.id DESC
      LIMIT :size
      """, nativeQuery = true)
    List<ChatRoomListItemProjection> findChatRoomListNextPage(
            @Param("userId") Long userId,
            @Param("cursorLastMessageId") Long cursorLastMessageId,
            @Param("size") int size
    );

    @Modifying
    @Query("""
      UPDATE ChatRoomMember m
      SET m.lastReadMessageId = :lastReadMessageId
      WHERE m.roomId = :roomId
        AND m.userId = :userId
        AND (m.lastReadMessageId IS NULL OR m.lastReadMessageId < :lastReadMessageId)
  """)
    int updateLastReadMessageId(
            @Param("roomId") Long roomId,
            @Param("userId") Long userId,
            @Param("lastReadMessageId") Long lastReadMessageId
    );

    @Query(value = """
      SELECT m.user_id
      FROM chat_room_member m
      JOIN chat_room r ON r.id = m.room_id
      WHERE r.room_type = 'CHATBOT'
        AND m.room_id = :roomId
        AND m.role = 'GUEST'
        AND m.status = 'APPROVED'
      ORDER BY m.id DESC
      LIMIT 1
      """, nativeQuery = true)
    Optional<Long> findChatbotBotUserIdByRoomId(@Param("roomId") Long roomId);


    // 동행에 맞는 roomID return
    @Query(value = """
        select crm.room_id
        from chat_room_member crm
        join chat_room cr on cr.id = crm.room_id
        where cr.companion_id = :companionId
          and crm.user_id = :userId
          and crm.status = 'APPROVED'
        limit 1
        """, nativeQuery = true)
    Optional<Long> findRoomIdByCompanionIdAndUserId(
            @Param("companionId") Long companionId,
            @Param("userId") Long userId
    );
}
