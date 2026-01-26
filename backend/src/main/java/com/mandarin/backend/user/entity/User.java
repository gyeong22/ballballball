package com.mandarin.backend.user.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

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

    @Column(name = "nickname", unique=true)
    private String nickname;

    @Enumerated(EnumType.STRING)
    @Column(name = "baseball_level")
    private BaseballLevel baseballLevel;

    @Column(name = "role", nullable = false)
    private String role;

    @Column(name = "signup_completed", nullable = false)
    private Boolean signupCompleted;

    public static User newSocialUser() {
        User u = new User();
        u.role = "USER";
        u.signupCompleted = false;
        return u;
    }

    public void completeOnboarding(String nickname, Long favoriteTeam, BaseballLevel baseballLevel) {
        this.nickname = nickname;
        this.favoriteTeam = favoriteTeam;
        this.baseballLevel = baseballLevel;
        this.signupCompleted = true;
    }
}
