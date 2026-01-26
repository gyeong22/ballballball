package com.mandarin.backend.user.domain;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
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

    @Column(name = "nickname")
    private String nickname;

    @Column(name = "baseball_level")
    private String baseballLevel;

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

    public void completeOnboarding(Long favoriteTeam, String nickname, String baseballLevel) {
        this.favoriteTeam = favoriteTeam;
        this.nickname = nickname;
        this.baseballLevel = baseballLevel;
        this.signupCompleted = true;
    }
}
