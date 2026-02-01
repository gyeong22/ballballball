package com.mandarin.backend.community.repository;

import com.mandarin.backend.community.entity.Category;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategoryRepository extends JpaRepository<Category, Long> {
}
