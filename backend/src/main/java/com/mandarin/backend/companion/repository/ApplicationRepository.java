package com.mandarin.backend.companion.repository;

import com.mandarin.backend.companion.entity.ApplicationStatus;
import com.mandarin.backend.companion.entity.CompanionApplication;
import com.mandarin.backend.companion.entity.CompanionParticipant;
import com.mandarin.backend.companion.entity.ParticipantStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ApplicationRepository extends JpaRepository<CompanionApplication, Long> {

    List<CompanionApplication> findAllByCompanionIdAndStatus(
            Long companionId,
            ApplicationStatus status
    );

}
