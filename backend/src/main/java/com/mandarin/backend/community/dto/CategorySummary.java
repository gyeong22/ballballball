package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.Category;

public class CategorySummary {
    private Long id;
    private String name;

    private CategorySummary(Long id, String name) {
        this.id = id;
        this.name = name;
    }

    public static CategorySummary of(Category category) {
        return new CategorySummary(category.getId(), category.getName());
    }

    public Long getId() { return id; }
    public String getName() { return name; }
}
