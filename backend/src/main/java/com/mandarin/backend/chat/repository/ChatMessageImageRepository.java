package com.mandarin.backend.chat.repository;

import com.mandarin.backend.chat.entity.ChatMessageImage;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ChatMessageImageRepository extends JpaRepository<ChatMessageImage, Long> {
}
