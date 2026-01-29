package com.mandarin.backend.community.dto;

public class CategoryCreateRequest {

    private String name;
    private String description;

    protected CategoryCreateRequest() {}

    public CategoryCreateRequest(String name, String description) {
        this.name = name;
        this.description = description;
    }

    public String getName() { return name; }
    public String getDescription() { return description; }
}
