package com.grownited.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.grownited.entity.CategoryEntity;

@Repository
public interface CategoryRepository extends JpaRepository<CategoryEntity, Integer> {

    // Used in controller to check duplicate before saving
    Optional<CategoryEntity> findByCategoryNameIgnoreCase(String categoryName);

    // Used in hackathon dropdowns — only active categories
    List<CategoryEntity> findByActiveTrue();
}
