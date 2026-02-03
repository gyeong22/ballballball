package com.mandarin.backend.companion.repository;

import com.mandarin.backend.companion.dto.ApplicationDetailResponse;
import com.mandarin.backend.companion.entity.ApplicationStatus;
import com.mandarin.backend.companion.entity.CompanionApplication;
import com.mandarin.backend.companion.entity.CompanionParticipant;
import com.mandarin.backend.companion.entity.ParticipantStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import javax.swing.text.html.Option;
import java.util.List;
import java.util.Optional;

public interface ApplicationRepository extends JpaRepository<CompanionApplication, Long> {

    Optional<CompanionApplication> findByCompanionIdAndApplicantId(
            Long companionId,
            Long participantId
    );

    List<CompanionApplication> findAllByCompanionIdAndStatus(
            Long companionId,
            ApplicationStatus status
    );

    @Query("""
select new com.mandarin.backend.companion.dto.ApplicationDetailResponse(
    a.applicantId,
    a.createdAt,
    a.message,

    c.companionId,
    c.title,

    u.userId,
    u.nickname,
    s.ageRange,
    s.gender,
    u.profileImageKey
)
from CompanionApplication a
join Companion c on c.companionId = a.companionId
join User u on u.userId = a.applicantId
left join SocialLogin s on s.user = u
where a.companionApplicationId = :applicationId
""")
    Optional<ApplicationDetailResponse> findApplicationDetail(
            @Param("applicationId") Long applicationId
    );


}
