package com.mandarin.backend.onboarding.entity;

import com.mandarin.backend.user.entity.User;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "user_onboarding_answer")
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class UserOnboardingAnswer {

    @EmbeddedId
    private UserOnboardingAnswerId id;

    @MapsId("userId")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @MapsId("questionId")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "question_id", nullable = false)
    private OnboardingQuestion question;

    @MapsId("optionId")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "option_id", nullable = false)
    private OnboardingOption option;

    public static UserOnboardingAnswer of(
            User user,
            OnboardingQuestion question,
            OnboardingOption option
    ) {
        return new UserOnboardingAnswer(user, question, option);
    }

    protected UserOnboardingAnswer(
            User user,
            OnboardingQuestion question,
            OnboardingOption option
    ) {
        this.user = user;
        this.question = question;
        this.option = option;
        this.id = new UserOnboardingAnswerId(
                user.getUserId(),
                question.getQuestionId(),
                option.getOptionId()
        );
    }
}

