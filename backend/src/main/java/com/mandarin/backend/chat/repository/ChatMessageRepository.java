package com.mandarin.backend.chat.repository;

import com.mandarin.backend.chat.entity.ChatMessage;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ChatMessageRepository extends JpaRepository<ChatMessage, Long> {


    /**
     * roomId 기준 + cursor(id) 이전 메시지 조회
     * 최신 → 과거 순으로 가져온다 (DESC)
     */
    List<ChatMessage> findByRoomIdAndIdLessThanOrderByIdDesc(
            Long roomId,
            Long cursor,
            Pageable pageable
    );
}
