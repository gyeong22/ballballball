package com.mandarin.backend.ticket.entity;

import com.mandarin.backend.user.entity.Team;
import jakarta.persistence.*;
import lombok.Getter;
@Entity
@Table(name = "team_alias")
@Getter
public class TeamAlias {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "team_alias_id")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "team_id", nullable = false)
    private Team team;

    @Column(nullable = false, length = 50)
    private String alias;

    @Column(name = "normalized_alias", nullable = false, length = 50)
    private String normalizedAlias;
}
