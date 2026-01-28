package com.mandarin.backend.onboarding.repository;

import com.mandarin.backend.onboarding.entity.UserOnboardingAnswer;
import com.mandarin.backend.onboarding.entity.UserOnboardingAnswerId;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserOnboardingAnswerRepository extends JpaRepository<UserOnboardingAnswer, UserOnboardingAnswerId> {
    void deleteByUser_UserIdAndQuestion_QuestionId(Long userId, Long questionId);
}
