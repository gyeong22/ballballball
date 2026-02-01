package com.mandarin.backend.community.dto;

import java.util.List;

public class CategoryListResponse {
    private List<CategoryResponse> categories;

    public CategoryListResponse(List<CategoryResponse> categories) {
        this.categories = categories;
    }

    public List<CategoryResponse> getCategories() { return categories; }
}
