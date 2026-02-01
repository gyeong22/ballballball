package com.mandarin.backend.onboarding.entity;

import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Entity
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Table(
        name="onboarding_option",
        uniqueConstraints = @UniqueConstraint(
                name="uk_onboarding_option_question_value",
                columnNames={"question_id","value_code"}
        )
)

public class OnboardingOption {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name="option_id",nullable = false)
    private Long optionId;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "question_id", nullable = false)
    private OnboardingQuestion question;

    @Column(name="value_code",nullable = false)
    private String valueCode;

    @Column(name="label",nullable = false)
    private String label;

    @Column(name="display_order",nullable = false)
    private int displayOrder;
}
