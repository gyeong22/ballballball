package com.mandarin.backend.chat.repository;

import com.mandarin.backend.chat.entity.ChatMessage;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

/**
 * 구현 내용
 * - 메시지 목록 페이징 조회 (무한 스크롤 / 더보기)
 * - 최신 메시지 n개 조회
 * - 커서 기반 이전 메시지 조회
 */
public interface ChatMessageRepository extends JpaRepository<ChatMessage, Long> {


    // 1) 최신 메시지부터 size개 (첫 진입)
    List<ChatMessage> findByRoomIdOrderByIdDesc(Long roomId, Pageable pageable);

    // 2) cursor(id)보다 작은 메시지 size개 (이전 내역 더보기)
    List<ChatMessage> findByRoomIdAndIdLessThanOrderByIdDesc(Long roomId, Long cursorId, Pageable pageable);

    // 3) 방의 가장 최신 메시지 1개 (채팅방 목록 preview용)
    ChatMessage findTop1ByRoomIdOrderByIdDesc(Long roomId);
}
