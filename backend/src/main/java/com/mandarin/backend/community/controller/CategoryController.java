package com.mandarin.backend.community.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.community.dto.CategoryCreateRequest;
import com.mandarin.backend.community.dto.CategoryListResponse;
import com.mandarin.backend.community.dto.CategoryResponse;
import com.mandarin.backend.community.entity.Category;
import com.mandarin.backend.community.service.CategoryService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/community/categories")
public class CategoryController {

    private final CategoryService categoryService;

    public CategoryController(CategoryService categoryService) {
        this.categoryService = categoryService;
    }

    @GetMapping
    public ApiResponse<CategoryListResponse> list() {
        List<Category> categories = categoryService.getCategories();
        List<CategoryResponse> items = categories.stream()
                .map(CategoryResponse::of)
                .toList();
        return ApiResponse.success(new CategoryListResponse(items));
    }

    @PostMapping
    public ResponseEntity<ApiResponse<CategoryResponse>> create(@RequestBody CategoryCreateRequest request) {
        Category category = categoryService.createCategory(request.getName(), request.getDescription());
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success(CategoryResponse.of(category)));
    }
}
