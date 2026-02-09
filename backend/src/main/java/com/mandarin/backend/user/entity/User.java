package com.mandarin.backend.user.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.OffsetDateTime;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "\"user\"")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "user_id")
    private Long userId;

    @Column(name = "favorite_team")
    private Long favoriteTeam;

    @Column(name = "name")
    private String name;

    @Column(name = "email")
    private String email;

    @Column(name = "nickname", unique = true)
    private String nickname;

    @Enumerated(EnumType.STRING)
    @Column(name = "baseball_level")
    private BaseballLevel baseballLevel;

    @Enumerated(EnumType.STRING)
    @Column(name = "role", nullable = false, length = 20)
    private UserRole role;

    @Column(name = "signup_completed", nullable = false)
    private Boolean signupCompleted;

    @Column(name = "companion_survey_completed", nullable = false)
    private Boolean companionSurveyCompleted;

    @Column(name = "phone_number")
    private String phoneNumber;

    @Column(name = "phone_verified_at")
    private OffsetDateTime phoneVerifiedAt;

    @Column(name = "profile_image_key")
    private String profileImageKey;

    @Column(name = "created_at", nullable = false, updatable = false)
    private OffsetDateTime createdAt;

    @Column(name = "updated_at")
    private OffsetDateTime updatedAt;

    @Column(name = "comment", columnDefinition = "TEXT")
    private String comment;

    @Column(
            name = "companion_temperature",
            precision = 4,
            scale = 1,
            nullable = false
    )
    private BigDecimal companionTemperature = new BigDecimal("36.5");

    @Column(name = "fcm_token")
    private String fcmToken;

    @PrePersist
    public void prePersist() {
        if (this.createdAt == null) this.createdAt = OffsetDateTime.now();
        if (this.role == null) this.role = UserRole.USER;
        if (this.signupCompleted == null) this.signupCompleted = false;
        if (this.companionSurveyCompleted == null) this.companionSurveyCompleted = false;
    }

    @PreUpdate
    public void preUpdate() {
        this.updatedAt = OffsetDateTime.now();
    }

    public static User newSocialUser() {
        User u = new User();
        u.companionTemperature = new BigDecimal("36.5");
        u.role = UserRole.USER;
        u.signupCompleted = false;
        u.companionSurveyCompleted = false;
        return u;
    }

    public void completeOnboarding(String nickname, Long favoriteTeam, BaseballLevel baseballLevel) {
        this.nickname = nickname;
        this.favoriteTeam = favoriteTeam;
        this.baseballLevel = baseballLevel;
        this.signupCompleted = true;
    }

    public void verifyPhone(String phoneNumber) {
        this.phoneNumber = phoneNumber;
        this.phoneVerifiedAt = OffsetDateTime.now();
    }

    public void updateCompanionTemperature(BigDecimal delta) {
        BigDecimal newTemp = this.companionTemperature.add(delta);
        newTemp = newTemp.max(BigDecimal.ZERO).min(new BigDecimal("99.0"));
        this.companionTemperature = newTemp;
    }

}
