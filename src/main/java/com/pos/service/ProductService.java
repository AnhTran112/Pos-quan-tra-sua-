package com.pos.service;

import com.pos.dao.CategoryDao;
import com.pos.dao.ProductDao;
import com.pos.entity.Category;
import com.pos.entity.Product;

import java.util.List;

public class ProductService {
    private final ProductDao productDao = new ProductDao();
    private final CategoryDao categoryDao = new CategoryDao();

    public List<Product> getAllProducts() {
        return productDao.getAllProducts();
    }

    public Product getProductById(Long id) {
        return productDao.findById(id);
    }

    public void createProduct(String name, String description, double price, int stockQuantity, String imageUrl, Long categoryId) {
        if (name == null || name.trim().isEmpty()) {
            throw new IllegalArgumentException("Tên sản phẩm không được để trống");
        }
        if (price < 0) {
            throw new IllegalArgumentException("Giá sản phẩm không được âm");
        }
        if (stockQuantity < 0) {
            throw new IllegalArgumentException("Số lượng tồn kho không được âm");
        }
        
        Category category = categoryDao.findById(categoryId);
        if (category == null) {
            throw new IllegalArgumentException("Category không tồn tại");
        }
        Product product = new Product(name, description, price, stockQuantity, imageUrl, category);
        productDao.save(product);
    }

    public void updateProduct(Long id, String name, String description, double price, int stockQuantity, String imageUrl, Long categoryId) {
        if (name == null || name.trim().isEmpty()) {
            throw new IllegalArgumentException("Tên sản phẩm không được để trống");
        }
        if (price < 0) {
            throw new IllegalArgumentException("Giá sản phẩm không được âm");
        }
        if (stockQuantity < 0) {
            throw new IllegalArgumentException("Số lượng tồn kho không được âm");
        }
        
        Category category = categoryDao.findById(categoryId);
        if (category == null) {
            throw new IllegalArgumentException("Category không tồn tại");
        }
        Product product = productDao.findById(id);
        if (product == null) {
            throw new IllegalArgumentException("Sản phẩm không tồn tại");
        }
        product.setName(name);
        product.setDescription(description);
        product.setPrice(price);
        product.setStockQuantity(stockQuantity);
        product.setImageUrl(imageUrl);
        product.setCategory(category);
        productDao.update(product);
    }

    public void deleteProduct(Long id) {
        productDao.delete(id);
    }
}
