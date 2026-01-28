package com.mandarin.backend.chat.repository;

import com.mandarin.backend.chat.entity.ChatRoom;
import com.mandarin.backend.chat.entity.ChatRoomStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface ChatRoomRepository extends JpaRepository<ChatRoom, Long>{

    boolean existsByIdAndStatus(Long roomId, ChatRoomStatus status);
    Optional<ChatRoom> findByCompanionId(Long companionId);
}
