package com.grownited.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.grownited.entity.CategoryEntity;
import com.grownited.repository.CategoryRepository;

@Controller
public class CategoryController {

    @Autowired
    CategoryRepository categoryRepository;

    // ================================
    // NEW CATEGORY — FORM
    // ================================

    @GetMapping("NewCategory")
    public String NewCategory(Model model,
            @RequestParam(value = "error",   required = false) String error,
            @RequestParam(value = "success", required = false) String success) {

        model.addAttribute("error",   error);
        model.addAttribute("success", success);
        return "NewCategory";
    }

    // ================================
    // SAVE CATEGORY — with validation
    // ================================

    @PostMapping("saveCategory")
    public String saveCategory(
            @RequestParam(value = "categoryName", required = false) String categoryName,
            Model model) {

        // 1. NULL / EMPTY check
        if (categoryName == null || categoryName.trim().isEmpty()) {
            return "redirect:/NewCategory?error=empty";
        }

        String trimmed = categoryName.trim();

        // 2. DUPLICATE check — case-insensitive
        Optional<CategoryEntity> existing =
                categoryRepository.findByCategoryNameIgnoreCase(trimmed);

        if (existing.isPresent()) {
            return "redirect:/NewCategory?error=duplicate";
        }

        // 3. SAVE
        CategoryEntity category = new CategoryEntity();
        category.setCategoryName(trimmed);
        category.setActive(true);
        categoryRepository.save(category);

        return "redirect:/listCategory?success=saved";
    }

    // ================================
    // LIST CATEGORY
    // ================================

    @GetMapping("listCategory")
    public String listCategory(Model model,
            @RequestParam(value = "success", required = false) String success) {

        List<CategoryEntity> categoryList = categoryRepository.findAll();
        model.addAttribute("categoryList", categoryList);
        model.addAttribute("success",      success);
        return "ListCategory";
    }

    // ================================
    // DELETE CATEGORY
    // ================================

    @GetMapping("/deleteCategory")
    public String deleteCategory(@RequestParam("id") Integer categoryId) {
        categoryRepository.deleteById(categoryId);
        return "redirect:/listCategory";
    }

    // ================================
    // EDIT CATEGORY — FORM
    // ================================

    @GetMapping("/editCategory")
    public String editCategory(
            @RequestParam("categoryId") Integer categoryId,
            Model model,
            @RequestParam(value = "error", required = false) String error) {

        Optional<CategoryEntity> opCategory = categoryRepository.findById(categoryId);

        if (opCategory.isEmpty()) {
            return "redirect:/listCategory";
        }

        model.addAttribute("category", opCategory.get());
        model.addAttribute("error",    error);
        return "editCategory";
    }

    // ================================
    // UPDATE CATEGORY — with validation
    // ================================

    @PostMapping("/updateCategory")
    public String updateCategory(
            @RequestParam("categoryId")   Integer categoryId,
            @RequestParam(value = "categoryName", required = false) String categoryName,
            @RequestParam(value = "active", required = false) Boolean active) {

        // 1. NULL / EMPTY check
        if (categoryName == null || categoryName.trim().isEmpty()) {
            return "redirect:/editCategory?categoryId=" + categoryId + "&error=empty";
        }

        String trimmed = categoryName.trim();

        // 2. DUPLICATE check — ignore the current record itself
        Optional<CategoryEntity> existing =
                categoryRepository.findByCategoryNameIgnoreCase(trimmed);

        if (existing.isPresent() && !existing.get().getCategoryId().equals(categoryId)) {
            return "redirect:/editCategory?categoryId=" + categoryId + "&error=duplicate";
        }

        // 3. UPDATE
        Optional<CategoryEntity> opCategory = categoryRepository.findById(categoryId);
        if (opCategory.isEmpty()) {
            return "redirect:/listCategory";
        }

        CategoryEntity category = opCategory.get();
        category.setCategoryName(trimmed);
        category.setActive(active != null && active);
        categoryRepository.save(category);

        return "redirect:/listCategory?success=updated";
    }
}
