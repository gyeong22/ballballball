package com.mandarin.backend.onboarding.repository;

import com.mandarin.backend.onboarding.entity.OnboardingQuestion;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface OnboardingRepository extends JpaRepository<OnboardingQuestion, Long> {
    @Query("""
        select distinct q
        from OnboardingQuestion q
        left join fetch q.options o
        order by q.displayOrder asc, o.displayOrder asc
    """)
    List<OnboardingQuestion> findAllWithOptionsOrderBy();

    @Query("""
    select distinct q
    from OnboardingQuestion q
    left join fetch q.options o
    where q.questionId = :questionId
    """)
    OnboardingQuestion findByIdWithOptions(Long questionId);

}
