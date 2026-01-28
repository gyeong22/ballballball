package com.mandarin.backend.companion.repository;

import com.mandarin.backend.companion.entity.ApplicationStatus;
import com.mandarin.backend.companion.entity.CompanionApplication;
import com.mandarin.backend.companion.entity.CompanionParticipant;
import com.mandarin.backend.companion.entity.ParticipantStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import javax.swing.text.html.Option;
import java.util.List;
import java.util.Optional;

public interface ApplicationRepository extends JpaRepository<CompanionApplication, Long> {

    Optional<CompanionApplication> findByCompanionIdAndApplicationId(
            Long companionId,
            Long participantId
    );

    List<CompanionApplication> findAllByCompanionIdAndStatus(
            Long companionId,
            ApplicationStatus status
    );

}
