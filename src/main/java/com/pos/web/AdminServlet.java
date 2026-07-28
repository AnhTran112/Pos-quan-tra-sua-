package com.pos.web;

import com.pos.entity.Category;
import com.pos.entity.Product;
import com.pos.service.CategoryService;
import com.pos.service.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/products")
public class AdminServlet extends HttpServlet {
    private final ProductService productService = new ProductService();
    private final CategoryService categoryService = new CategoryService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Product> products = productService.getAllProducts();
        List<Category> categories = categoryService.getAllCategories();

        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        request.setAttribute("pageTitle", "Quản lý sản phẩm");
        request.getRequestDispatcher("/admin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if ("add".equals(action)) {
                String name = request.getParameter("name");
                String description = request.getParameter("description");
                double price = Double.parseDouble(request.getParameter("price"));
                int stock = Integer.parseInt(request.getParameter("stockQuantity"));
                String imageUrl = request.getParameter("imageUrl");
                Long categoryId = Long.parseLong(request.getParameter("categoryId"));

                productService.createProduct(name, description, price, stock, imageUrl, categoryId);
                request.setAttribute("successMessage", "Đã thêm sản phẩm mới thành công.");
            } else if ("update".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                String name = request.getParameter("name");
                String description = request.getParameter("description");
                double price = Double.parseDouble(request.getParameter("price"));
                int stock = Integer.parseInt(request.getParameter("stockQuantity"));
                String imageUrl = request.getParameter("imageUrl");
                Long categoryId = Long.parseLong(request.getParameter("categoryId"));

                productService.updateProduct(id, name, description, price, stock, imageUrl, categoryId);
                request.setAttribute("successMessage", "Đã cập nhật sản phẩm thành công.");
            } else if ("delete".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                productService.deleteProduct(id);
                request.setAttribute("successMessage", "Đã xóa sản phẩm.");
            } else if ("addCategory".equals(action)) {
                String name = request.getParameter("categoryName");
                String description = request.getParameter("categoryDescription");
                categoryService.createCategory(name, description);
                request.setAttribute("successMessage", "Đã thêm danh mục mới thành công.");
            } else if ("deleteCategory".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                categoryService.deleteCategory(id);
                request.setAttribute("successMessage", "Đã xóa danh mục.");
            } else {
                request.setAttribute("errorMessage", "Hành động không hợp lệ.");
            }
        } catch (Exception ex) {
            request.setAttribute("errorMessage", ex.getMessage());
        }

        doGet(request, response);
    }
}
