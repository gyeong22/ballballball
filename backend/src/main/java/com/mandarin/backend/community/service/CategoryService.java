package com.mandarin.backend.community.service;

import com.mandarin.backend.community.entity.Category;

import java.util.List;

public interface CategoryService {
    List<Category> getCategories();
    Category createCategory(String name, String description);
}
