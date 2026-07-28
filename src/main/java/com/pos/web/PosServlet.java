package com.pos.web;

import com.pos.entity.Category;
import com.pos.entity.Product;
import com.pos.entity.Customer;
import com.pos.entity.Voucher;
import com.pos.service.CategoryService;
import com.pos.service.ProductService;
import com.pos.service.CustomerService;
import com.pos.service.VoucherService;
import com.pos.util.SeedData;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/pos")
public class PosServlet extends HttpServlet {
    private final ProductService productService = new ProductService();
    private final CategoryService categoryService = new CategoryService();
    private final CustomerService customerService = new CustomerService();
    private final VoucherService voucherService = new VoucherService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        SeedData.ensureSeedData();
        sanitizeCart(request);

        String keyword = request.getParameter("keyword");
        String categoryIdParam = request.getParameter("categoryId");

        List<Product> products = productService.getAllProducts();
        List<Category> categories = categoryService.getAllCategories();
        List<Customer> customers = customerService.getAllCustomers();
        List<Voucher> vouchers = voucherService.getAllVouchers();

        if (keyword != null && !keyword.isBlank()) {
            String term = keyword.toLowerCase();
            products = products.stream()
                    .filter(product -> product.getName().toLowerCase().contains(term)
                            || (product.getDescription() != null && product.getDescription().toLowerCase().contains(term)))
                    .toList();
        }

        if (categoryIdParam != null && !categoryIdParam.isBlank()) {
            try {
                long categoryId = Long.parseLong(categoryIdParam);
                products = products.stream()
                        .filter(product -> product.getCategory() != null && product.getCategory().getId().equals(categoryId))
                        .toList();
            } catch (NumberFormatException ignored) {
            }
        }

        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        request.setAttribute("customers", customers);
        request.setAttribute("vouchers", vouchers);
        request.setAttribute("keyword", keyword != null ? keyword : "");
        request.setAttribute("selectedCategoryId", categoryIdParam);
        request.setAttribute("pageTitle", "POS Trà Sữa");
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    @SuppressWarnings("unchecked")
    private void sanitizeCart(HttpServletRequest request) {
        jakarta.servlet.http.HttpSession session = request.getSession(false);
        if (session == null) {
            return;
        }

        List<CartServlet.CartItem> cart = (List<CartServlet.CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            return;
        }

        List<CartServlet.CartItem> validItems = new java.util.ArrayList<>();
        for (CartServlet.CartItem item : cart) {
            Product product = productService.getProductById(item.productId);
            if (product != null) {
                item.productName = product.getName();
                double calcPrice = product.getPrice();
                if ("L".equals(item.size)) calcPrice += 5000;
                else if ("XL".equals(item.size)) calcPrice += 10000;
                item.price = calcPrice;
                validItems.add(item);
            }
        }

        if (validItems.size() != cart.size()) {
            session.setAttribute("cart", validItems);
        }
    }
}
