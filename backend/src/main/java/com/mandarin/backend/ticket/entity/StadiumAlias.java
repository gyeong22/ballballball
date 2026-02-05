package com.mandarin.backend.ticket.entity;

import jakarta.persistence.*;
import lombok.Getter;

@Entity
@Table(name = "stadium_alias")
@Getter
public class StadiumAlias {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "stadium_alias_id")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "stadium_id", nullable = false)
    private Stadium stadium;

    @Column(nullable = false, length = 50)
    private String alias;

    @Column(name = "normalized_alias", nullable = false, length = 50)
    private String normalizedAlias;
}
