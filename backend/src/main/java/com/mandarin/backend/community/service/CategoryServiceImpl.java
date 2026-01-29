package com.mandarin.backend.community.service;

import com.mandarin.backend.community.entity.Category;
import com.mandarin.backend.community.repository.CategoryRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class CategoryServiceImpl implements CategoryService {

    private final CategoryRepository categoryRepository;

    public CategoryServiceImpl(CategoryRepository categoryRepository) {
        this.categoryRepository = categoryRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public List<Category> getCategories() {
        return categoryRepository.findAll();
    }

    @Override
    @Transactional
    public Category createCategory(String name, String description) {
        Category category = Category.of(name, description);
        return categoryRepository.save(category);
    }
}
