package com.mandarin.backend.companion.repository;


import com.mandarin.backend.companion.dto.CompanionViewResponse;
import com.mandarin.backend.companion.entity.Companion;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface CompanionRepository extends JpaRepository<Companion, Long> {

    List<Companion> findByHostUserId(Long userId);  // 본인이 만든 동행 글 조회

    List<Companion> findByCategory(String category);


}
