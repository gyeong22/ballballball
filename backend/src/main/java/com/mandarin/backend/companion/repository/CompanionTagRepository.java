package com.mandarin.backend.companion.repository;

import com.mandarin.backend.companion.dto.CompanionTagResponse;
import com.mandarin.backend.companion.entity.CompanionTag;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface CompanionTagRepository extends JpaRepository<CompanionTag, Long> {

    @Query("""
        select new com.mandarin.backend.companion.dto.CompanionTagResponse(
            t.companionId,
            t.companionTagId,
            t.tagName
        )
        from CompanionTag t
        where t.companionId in :companionIds
    """)
    List<CompanionTagResponse> findTagsByCompanionIds(List<Long> companionIds);
}
