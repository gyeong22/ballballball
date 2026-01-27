package com.mandarin.backend.user.entity;

import lombok.Getter;

@Getter
public enum BaseballLevel {
    NEWBIE("뉴비"), VETERAN("고인물");

    private final String label;
    BaseballLevel(String label) {
        this.label = label;
    }
}
