package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.Category;

public class CategoryResponse {

    private Long id;
    private String name;
    private String description;

    private CategoryResponse(Long id, String name, String description) {
        this.id = id;
        this.name = name;
        this.description = description;
    }

    public static CategoryResponse of(Category category) {
        return new CategoryResponse(
                category.getId(),
                category.getName(),
                category.getDescription()
        );
    }

    public Long getId() { return id; }
    public String getName() { return name; }
    public String getDescription() { return description; }
}
