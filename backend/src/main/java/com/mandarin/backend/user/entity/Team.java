package com.mandarin.backend.user.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Entity
@Table(name="team")
@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
public class Team {
    @Id
    @Column(name="team_id")
    private Long teamId;

    @Column(name="name", nullable = false)
    private String name;

    @Column(name="code", nullable = false, unique=true)
    private String code;

}
