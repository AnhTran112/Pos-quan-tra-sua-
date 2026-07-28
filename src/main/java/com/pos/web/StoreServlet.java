package com.pos.web;

import com.pos.entity.Category;
import com.pos.entity.Product;
import com.pos.entity.Customer;
import com.pos.entity.OrderEntity;
import com.pos.entity.OrderItem;
import com.pos.entity.Voucher;
import com.pos.service.CategoryService;
import com.pos.service.ProductService;
import com.pos.service.OrderService;
import com.pos.service.VoucherService;
import com.pos.service.CustomerService;
import com.pos.util.SeedData;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet({"/store", "/store/checkout", "/store/contact", "/store/payment", "/store/success", "/store/orders", "/store/profile"})
public class StoreServlet extends HttpServlet {
    private final ProductService productService = new ProductService();
    private final CategoryService categoryService = new CategoryService();
    private final OrderService orderService = new OrderService();
    private final VoucherService voucherService = new VoucherService();
    private final CustomerService customerService = new CustomerService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        SeedData.ensureSeedData();
        String path = request.getServletPath();

        if ("/store/checkout".equals(path)) {
            loadCheckoutPage(request, response);
        } else if ("/store/contact".equals(path)) {
            request.getRequestDispatcher("/store_contact.jsp").forward(request, response);
        } else if ("/store/payment".equals(path)) {
            loadPaymentPage(request, response);
        } else if ("/store/success".equals(path)) {
            request.getRequestDispatcher("/store_success.jsp").forward(request, response);
        } else if ("/store/orders".equals(path)) {
            loadOrderHistory(request, response);
        } else if ("/store/profile".equals(path)) {
            loadProfilePage(request, response);
        } else {
            // Default store home
            loadStoreHome(request, response);
        }
    }

    private void loadOrderHistory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Customer customer = (Customer) session.getAttribute("currentCustomer");
        if (customer == null) {
            response.sendRedirect(request.getContextPath() + "/store/login");
            return;
        }

        List<OrderEntity> orders = orderService.getOrdersByCustomerId(customer.getId());
        request.setAttribute("orders", orders);
        request.getRequestDispatcher("/store_orders.jsp").forward(request, response);
    }

    private void loadProfilePage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Customer customer = (Customer) session.getAttribute("currentCustomer");
        if (customer == null) {
            response.sendRedirect(request.getContextPath() + "/store/login");
            return;
        }
        
        // Refresh customer from DB to get latest info
        Customer latestCustomer = customerService.getCustomerById(customer.getId());
        session.setAttribute("currentCustomer", latestCustomer);
        
        request.getRequestDispatcher("/store_profile.jsp").forward(request, response);
    }

    private void loadStoreHome(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        String categoryIdParam = request.getParameter("categoryId");

        List<Product> products = productService.getAllProducts();
        List<Category> categories = categoryService.getAllCategories();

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
        request.setAttribute("keyword", keyword != null ? keyword : "");
        request.setAttribute("selectedCategoryId", categoryIdParam);
        request.getRequestDispatcher("/store_home.jsp").forward(request, response);
    }

    @SuppressWarnings("unchecked")
    private void loadCheckoutPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("currentCustomer") == null) {
            response.sendRedirect(request.getContextPath() + "/store/login");
            return;
        }
        
        List<CartServlet.CartItem> cart = (List<CartServlet.CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/store");
            return;
        }

        // Pass vouchers list for selection
        List<Voucher> vouchers = voucherService.getAllVouchers();
        request.setAttribute("vouchers", vouchers);
        request.getRequestDispatcher("/store_checkout.jsp").forward(request, response);
    }

    private void loadPaymentPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("currentCustomer") == null) {
            response.sendRedirect(request.getContextPath() + "/store/login");
            return;
        }
            
        String type = request.getParameter("type");
        String orderCode = request.getParameter("orderCode");
        
        request.setAttribute("orderCode", orderCode);
        request.setAttribute("amount", request.getParameter("amount"));
        
        if ("momo".equalsIgnoreCase(type)) {
            request.getRequestDispatcher("/payment_momo.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/payment_transfer.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/store/checkout".equals(path)) {
            processOnlineCheckout(request, response);
        } else if ("/store/payment".equals(path)) {
            // Confirming mock payment
            String orderCode = request.getParameter("orderCode");
            String action = request.getParameter("action");
            
            if ("confirmPayment".equals(action)) {
                orderService.updateStatusByCode(orderCode, "PAID");
                response.sendRedirect(request.getContextPath() + "/store/success?ordered=1&orderCode=" + orderCode);
            }
        } else if ("/store/contact".equals(path)) {
            try {
                String name = request.getParameter("name");
                String phone = request.getParameter("phone");
                String subject = request.getParameter("subject");
                String message = request.getParameter("message");

                if (name != null && phone != null && subject != null && message != null) {
                    com.pos.dao.ContactDao contactDao = new com.pos.dao.ContactDao();
                    com.pos.entity.ContactEntity contact = new com.pos.entity.ContactEntity(name, phone, subject, message);
                    contactDao.save(contact);
                    request.setAttribute("successMessage", "Cảm ơn bạn đã phản hồi! Chúng tôi sẽ liên hệ lại sớm nhất.");
                } else {
                    request.setAttribute("errorMessage", "Vui lòng điền đầy đủ thông tin.");
                }
            } catch (Exception ex) {
                request.setAttribute("errorMessage", "Lỗi: " + ex.getMessage());
            }
            request.getRequestDispatcher("/store_contact.jsp").forward(request, response);
        } else if ("/store/profile".equals(path)) {
            HttpSession session = request.getSession();
            Customer customer = (Customer) session.getAttribute("currentCustomer");
            if (customer != null) {
                try {
                    String fullName = request.getParameter("fullName");
                    String phone = request.getParameter("phone");
                    String email = request.getParameter("email");
                    String address = request.getParameter("address");

                    customerService.updateCustomer(customer.getId(), fullName, phone, email, address);
                    request.setAttribute("successMessage", "Cập nhật thông tin thành công!");
                    
                    // Refresh customer in session
                    Customer updated = customerService.getCustomerById(customer.getId());
                    session.setAttribute("currentCustomer", updated);
                } catch (Exception ex) {
                    request.setAttribute("errorMessage", ex.getMessage());
                }
                request.getRequestDispatcher("/store_profile.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/store/login");
            }
        }
    }

    @SuppressWarnings("unchecked")
    private void processOnlineCheckout(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("currentCustomer") == null) {
            response.sendRedirect(request.getContextPath() + "/store/login");
            return;
        }
        
        List<CartServlet.CartItem> cart = (List<CartServlet.CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            session.setAttribute("cartError", "Giỏ hàng của bạn đang trống.");
            response.sendRedirect(request.getContextPath() + "/store");
            return;
        }

        try {
            String fullName = request.getParameter("fullName");
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");
            String address = request.getParameter("address");
            String paymentMethod = request.getParameter("paymentMethod");
            String voucherCode = request.getParameter("voucherCode");

            if (phone == null || phone.isBlank() || fullName == null || fullName.isBlank() || address == null || address.isBlank()) {
                throw new IllegalArgumentException("Vui lòng điền đầy đủ Họ tên, Số điện thoại và Địa chỉ giao hàng.");
            }

            OrderEntity order = new OrderEntity();
            order.setPaymentMethod(paymentMethod);
            order.setCustomerPhone(phone.trim());
            order.setCustomerName(fullName.trim());
            order.setVoucherCode(voucherCode);
            order.setStatus("PENDING"); // Online orders start as PENDING
            order.setItems(new ArrayList<>());

            for (CartServlet.CartItem item : cart) {
                Product product = productService.getProductById(item.productId);
                if (product == null) continue;

                OrderItem orderItem = new OrderItem();
                orderItem.setProduct(product);
                orderItem.setQuantity(item.quantity);
                orderItem.setSize(item.size);
                orderItem.setOrderEntity(order);
                order.getItems().add(orderItem);
            }

            OrderEntity savedOrder = orderService.createOrder(order);
            session.removeAttribute("cart");

            double finalAmount = savedOrder.getTotalAmount();
            String code = savedOrder.getOrderCode();

            if ("Chuyển khoản".equalsIgnoreCase(paymentMethod)) {
                response.sendRedirect(request.getContextPath() + "/store/payment?type=transfer&orderCode=" + code + "&amount=" + finalAmount);
            } else if ("MoMo".equalsIgnoreCase(paymentMethod)) {
                response.sendRedirect(request.getContextPath() + "/store/payment?type=momo&orderCode=" + code + "&amount=" + finalAmount);
            } else {
                // COD
                response.sendRedirect(request.getContextPath() + "/store/success?ordered=1&orderCode=" + code);
            }

        } catch (Exception ex) {
            request.setAttribute("errorMessage", ex.getMessage());
            loadCheckoutPage(request, response);
        }
    }
}
