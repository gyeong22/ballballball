package com.mandarin.backend.ticket.entity;

import jakarta.persistence.*;
import lombok.Getter;

@Entity
@Table(name = "stadium")
@Getter
public class Stadium {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "stadium_id")
    private Long id;

    @Column(nullable = false)
    private String name;
}
