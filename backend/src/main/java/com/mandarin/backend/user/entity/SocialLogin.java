package com.mandarin.backend.user.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor
@Entity
@Table(
        name = "social_login",
        uniqueConstraints = {
                @UniqueConstraint(name = "uk_provider_provider_user_id",
                        columnNames = {"provider", "provider_user_id"})
        }
)
public class SocialLogin {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "social_login_id")
    private Long socialLoginId;

    @OneToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false, unique = true)
    private User user;

    @Column(name = "provider", nullable = false, length = 20)
    private String provider;

    @Column(name = "provider_user_id", nullable = false)
    private String providerUserId;

    @Column(name = "social_email")
    private String socialEmail;

    @Column(name = "name")
    private String name;

    @Column(name = "mobile")
    private String mobile;

    @Column(name = "gender")
    private String gender;

    @Column(name = "age_range")
    private String ageRange;

    @Column(name = "birth_year")
    private String birthYear;

    public static SocialLogin of(User user, String provider, String providerUserId, String name,
                                 String email, String gender, String age, String birthYear, String mobile) {
        SocialLogin sl = new SocialLogin();
        sl.user = user;
        sl.provider = provider;
        sl.providerUserId = providerUserId;
        sl.name = name;
        sl.socialEmail = email;
        sl.gender = gender;
        sl.ageRange = age; // 연령대
        sl.birthYear = birthYear;
        sl.mobile = mobile;
        return sl;
    }
}