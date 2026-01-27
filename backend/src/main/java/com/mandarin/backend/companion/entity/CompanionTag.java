package com.mandarin.backend.companion.entity;

import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "companion_tag")
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Getter
public class CompanionTag {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long companionTagId;

    private Long companionId;

    private String tagName;
}
