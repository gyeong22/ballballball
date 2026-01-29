package com.mandarin.backend.dutchpay.repository;

import com.mandarin.backend.companion.entity.CompanionParticipant;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface CompanionParticipantRepository extends JpaRepository<CompanionParticipant, Long> {

    @Query("select cp.participantId from CompanionParticipant cp where cp.companionId = :companionId")
    List<Long> findUserIdsByCompanionId(@Param("companionId") Long companionId);
}
