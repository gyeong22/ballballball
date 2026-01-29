package com.mandarin.backend.onboarding.entity;

import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.util.ArrayList;
import java.util.List;

@Entity
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Table(
        name="onboarding_question",
        uniqueConstraints = @UniqueConstraint(name="uk_onboarding_question_code", columnNames="code")
)
public class OnboardingQuestion {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name="question_id")
    private Long questionId;

    @Column(name="code",nullable = false)
    private String code;

    @Column(name="title",nullable = false)
    private String title;

    @Enumerated(EnumType.STRING)
    @Column(name = "answer_type", nullable = false, length = 20)
    private AnswerType answerType;

    @Column(name="max_select",nullable = false)
    private int maxSelect=1;

    @Column(name="display_order",nullable = false)
    private int displayOrder;

    @OneToMany(mappedBy = "question", fetch = FetchType.LAZY)
    @OrderBy("displayOrder ASC")
    private List<OnboardingOption> options = new ArrayList<>();
}
