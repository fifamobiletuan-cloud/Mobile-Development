package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;
import java.util.UUID;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Category;

public interface CategoryService {
    Category createCategory(Category category);
    Category getCategoryById(UUID categoryId);
    List<Category> getAllCategorys();
    Category updateCategory(Category category);
    void deleteCategory(UUID categoryId);
}
