package com.mandarin.backend.companion.repository;

import com.mandarin.backend.companion.dto.ParticipantInfoResponse;
import com.mandarin.backend.companion.entity.CompanionParticipant;
import com.mandarin.backend.companion.entity.ParticipantStatus;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface ParticipantRepository extends JpaRepository<CompanionParticipant, Long> {

    List<CompanionParticipant> findAllByCompanionIdAndStatus(
            Long companionId,
            ParticipantStatus status
    );

    Optional<CompanionParticipant> findByCompanionIdAndParticipantId(
            Long companionId,
            Long participantId
    );

    int countByCompanionIdAndStatus(
            Long companionId,
            ParticipantStatus status
    );


    @Query("""
    select new com.mandarin.backend.companion.dto.ParticipantInfoResponse(
       p.companionParticipantId,
                      u.userId,
                      u.profileImageKey,
                      u.nickname
    )
    from CompanionParticipant p
    join User u on p.participantId = u.userId
    where p.companionId = :companionId
      and p.status = :status
""")
    List<ParticipantInfoResponse> findParticipantInfos(
            @Param("companionId") Long companionId,
            @Param("status") ParticipantStatus status
    );

    @Query("""
    select p.companionId
    from CompanionParticipant p
    where p.participantId = :userId
      and p.companionId in :companionIds
""")
    List<Long> findParticipatedCompanionIds(Long userId, List<Long> companionIds);


    @Query("""
    select p.companionId, count(p)
    from CompanionParticipant p
    where p.status = 'APPROVED'
      and p.companionId in :companionIds
    group by p.companionId
""")
    List<Object[]> countParticipants(List<Long> companionIds);

    long countByParticipantId(Long participandId);


}
