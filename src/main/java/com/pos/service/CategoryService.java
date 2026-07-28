package com.pos.service;

import com.pos.dao.CategoryDao;
import com.pos.entity.Category;

import java.util.List;

public class CategoryService {
    private final CategoryDao categoryDao = new CategoryDao();

    public List<Category> getAllCategories() {
        return categoryDao.getAllCategories();
    }

    public Category getCategoryById(Long id) {
        return categoryDao.findById(id);
    }

    public void createCategory(String name, String description) {
        if (name == null || name.isBlank()) {
            throw new IllegalArgumentException("Tên danh mục không được để trống");
        }
        Category category = new Category(name.trim(), description != null ? description.trim() : "");
        categoryDao.save(category);
    }

    public void updateCategory(Long id, String name, String description) {
        if (id == null) {
            throw new IllegalArgumentException("Thiếu mã danh mục");
        }
        if (name == null || name.isBlank()) {
            throw new IllegalArgumentException("Tên danh mục không được để trống");
        }

        Category category = categoryDao.findById(id);
        if (category == null) {
            throw new IllegalArgumentException("Không tìm thấy danh mục");
        }

        category.setName(name.trim());
        category.setDescription(description != null ? description.trim() : "");
        categoryDao.update(category);
    }

    public void deleteCategory(Long id) {
        if (id == null) {
            throw new IllegalArgumentException("Thiếu mã danh mục");
        }
        categoryDao.delete(id);
    }
}
