package com.mandarin.backend.companion.repository;


import com.mandarin.backend.companion.dto.CompanionViewResponse;
import com.mandarin.backend.companion.entity.Companion;
import com.mandarin.backend.companion.entity.CompanionCategory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface CompanionRepository extends JpaRepository<Companion, Long> {

    List<Companion> findByHostUserId(Long userId);  // 본인이 만든 동행 글 조회

    List<Companion> findByCategory(String category);



    @Query("""
    select new com.mandarin.backend.companion.dto.CompanionViewResponse(
        c.companionId,
        c.title,
        c.content,
        null,
        0,
        c.maxParticipants,
        false,
        u.profileImageUrl,
        c.hostUserId,
        u.nickname,
        s.ageRange,
        s.gender,
        c.status,
        c.createdAt
        
    )
    from Companion c
    left join User u on u.userId = c.hostUserId
    left join SocialLogin s on s.user = u
""")
    List<CompanionViewResponse> findCompanionBaseViews();



    @Query("""
    select new com.mandarin.backend.companion.dto.CompanionViewResponse(
        c.companionId,
        c.title,
        c.content,
        null,
        0,
        c.maxParticipants,
        false,
        u.profileImageUrl,
        c.hostUserId,
        u.nickname,
        s.ageRange,
        s.gender,
        c.status,
        c.createdAt
    )
    from Companion c
    left join User u on u.userId = c.hostUserId
    left join SocialLogin s on s.user = u
    where c.hostUserId = :userId
""")
    List<CompanionViewResponse> findCompanionViewByHosted(Long userId);


    @Query("""
    select distinct new com.mandarin.backend.companion.dto.CompanionViewResponse(
        c.companionId,
        c.title,
        c.content,
        null,
        0,
        c.maxParticipants,
        false,
        u.profileImageUrl,
        c.hostUserId,
        u.nickname,
        s.ageRange,
        s.gender,
        c.status,
        c.createdAt
    )
    from CompanionParticipant p
    left join Companion c on c.companionId = p.companionId
    left join User u on u.userId = c.hostUserId
    left join SocialLogin s on s.user = u
    where p.participantId = :userId
      and p.status = 'ACTIVE'
""")
    List<CompanionViewResponse> findCompanionViewByParticipated(@Param("userId") Long userId);


    @Query("""
    select new com.mandarin.backend.companion.dto.CompanionViewResponse(
       c.companionId,
        c.title,
        c.content,
        null,
        0,
        c.maxParticipants,
        false,
        u.profileImageUrl,
        c.hostUserId,
        u.nickname,
        s.ageRange,
        s.gender,
        c.status,
        c.createdAt
    )
    from Companion c
    left join User u on u.userId = c.hostUserId
    left join SocialLogin s on s.user = u
    where c.category = :category
""")
    List<CompanionViewResponse> findCompanionViewByCategory(@Param("category") CompanionCategory category);


    @Query("""
    select new com.mandarin.backend.companion.dto.CompanionViewResponse(
        c.companionId,
        c.title,
        c.content,
        null,
        0,
        c.maxParticipants,
        false,
        u.profileImageUrl,
        c.hostUserId,
        u.nickname,
        s.ageRange,
        s.gender,
        c.status,
        c.createdAt
    )
    from Companion c
    left join User u on u.userId = c.hostUserId
    left join SocialLogin s on s.user = u
    where c.companionId = :companionId
""")
    Optional<CompanionViewResponse> findCompanionViewById(
            @Param("companionId") Long companionId
    );

    @Query("""
        select new com.mandarin.backend.companion.dto.CompanionViewResponse(
            c.companionId,
            c.title,
            c.content,
            null,
            0,
            c.maxParticipants,
            case
                when exists (
                    select 1
                    from CompanionParticipant cp
                    where cp.companionId = c.companionId
                      and cp.participantId = :userId
                )
                then true
                else false
            end,
            u.profileImageUrl,
            u.userId,
            u.nickname,
            s.ageRange,
            s.gender,
            c.status,
            c.createdAt
        )
        from Companion c
        left join User u on u.userId = c.hostUserId
        left join SocialLogin s on s.user = u
        where c.companionId in :companionIds
    """)
    List<CompanionViewResponse> findCompanionViewsByIds(
            @Param("companionIds") List<Long> companionIds,
            @Param("userId") Long userId
    );


}
