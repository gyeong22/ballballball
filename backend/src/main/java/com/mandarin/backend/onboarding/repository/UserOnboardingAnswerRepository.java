package com.mandarin.backend.onboarding.repository;

import com.mandarin.backend.onboarding.entity.UserOnboardingAnswer;
import com.mandarin.backend.onboarding.entity.UserOnboardingAnswerId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

public interface UserOnboardingAnswerRepository extends JpaRepository<UserOnboardingAnswer, UserOnboardingAnswerId> {
    void deleteByUser_UserIdAndQuestion_QuestionId(Long userId, Long questionId);

    @Query("""
        select count(distinct a.question.questionId)
        from UserOnboardingAnswer a
        where a.user.userId = :userId
    """)
    long countDistinctQuestionByUserId(Long userId);
}
