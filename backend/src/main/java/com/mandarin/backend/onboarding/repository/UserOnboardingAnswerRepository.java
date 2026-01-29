package com.mandarin.backend.onboarding.repository;

import com.mandarin.backend.onboarding.dto.AnswerRow;
import com.mandarin.backend.onboarding.entity.UserOnboardingAnswer;
import com.mandarin.backend.onboarding.entity.UserOnboardingAnswerId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface UserOnboardingAnswerRepository extends JpaRepository<UserOnboardingAnswer, UserOnboardingAnswerId> {
    void deleteByUser_UserIdAndQuestion_QuestionId(Long userId, Long questionId);

    @Query("""
        select count(distinct a.question.questionId)
        from UserOnboardingAnswer a
        where a.user.userId = :userId
    """)
    long countDistinctQuestionByUserId(Long userId);

    @Query("""
    select new com.mandarin.backend.onboarding.dto.AnswerRow(
        q.code,
        o.valueCode,
        o.label,
        q.displayOrder,
        o.displayOrder
    )
    from UserOnboardingAnswer a
    join a.question q
    join a.option o
    where a.user.userId = :userId
    order by q.displayOrder asc, o.displayOrder asc
    """)
    List<AnswerRow> findAnswerRowsByUserId(@Param("userId") Long userId);

}
