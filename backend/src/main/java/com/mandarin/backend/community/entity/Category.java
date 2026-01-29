package com.mandarin.backend.community.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(name = "board")
public class Category extends BaseEntity {

    @Column(nullable = false, columnDefinition = "text")
    private String name;

    @Column(columnDefinition = "text")
    private String description;

    public static Category of(String name, String description) {
        Category c = new Category();
        c.name = name;
        c.description = description;
        return c;
    }

    public void update(String name, String description) {
        if (name != null) this.name = name;
        this.description = description;
    }
}