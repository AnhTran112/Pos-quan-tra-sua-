package com.pos.web;

import com.pos.entity.OrderEntity;
import com.pos.entity.OrderItem;
import com.pos.entity.Product;
import com.pos.entity.User;
import com.pos.service.OrderService;
import com.pos.service.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private final ProductService productService = new ProductService();
    private final OrderService orderService = new OrderService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String action = request.getParameter("action");
        String redirect = request.getParameter("redirect");
        
        // Ensure redirectUrl points to store if parameter is missing but referer is store
        String redirectUrl = "/pos";
        String referer = request.getHeader("referer");
        if ("store".equals(redirect) || (referer != null && referer.contains("/store"))) {
            redirectUrl = "/store";
        }

        // Enforce customer login for store cart actions
        if ("/store".equals(redirectUrl)) {
            if (session.getAttribute("currentCustomer") == null) {
                response.sendRedirect(request.getContextPath() + "/store/login");
                return;
            }
        }

        if ("add".equals(action)) {
            addToCart(request, session);
            response.sendRedirect(request.getContextPath() + redirectUrl + "?added=1");
            return;
        }

        if ("checkout".equals(action)) {
            checkout(request, session, response);
            return;
        }

        response.sendRedirect(request.getContextPath() + redirectUrl);
    }

    @SuppressWarnings("unchecked")
    private void addToCart(HttpServletRequest request, HttpSession session) {
        try {
            long productId = Long.parseLong(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            String size = request.getParameter("size");
            if (size == null || size.isBlank()) {
                size = "M";
            }
            if (quantity <= 0) {
                throw new IllegalArgumentException("Số lượng phải lớn hơn 0");
            }

            Product product = productService.getProductById(productId);
            if (product == null) {
                throw new IllegalArgumentException("Sản phẩm không tồn tại");
            }

            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            if (cart == null) {
                cart = new ArrayList<>();
            }

            final String finalSize = size;
            CartItem existing = cart.stream()
                    .filter(item -> item.productId == productId && finalSize.equals(item.size))
                    .findFirst()
                    .orElse(null);

            if (existing != null) {
                existing.quantity += quantity;
            } else {
                double price = product.getPrice();
                if ("L".equals(size)) price += 5000;
                else if ("XL".equals(size)) price += 10000;
                
                cart.add(new CartItem(productId, product.getName(), price, quantity, size));
            }

            session.setAttribute("cart", cart);
        } catch (Exception ex) {
            session.setAttribute("cartError", ex.getMessage());
        }
    }

    @SuppressWarnings("unchecked")
    private void checkout(HttpServletRequest request, HttpSession session, HttpServletResponse response)
            throws IOException {
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            session.setAttribute("cartError", "Giỏ hàng trống");
            response.sendRedirect(request.getContextPath() + "/pos");
            return;
        }

        try {
            List<CartItem> validCart = new ArrayList<>();
            for (CartItem item : cart) {
                Product product = productService.getProductById(item.productId);
                if (product == null) {
                    continue;
                }
                item.productName = product.getName();
                double calcPrice = product.getPrice();
                if ("L".equals(item.size)) calcPrice += 5000;
                else if ("XL".equals(item.size)) calcPrice += 10000;
                item.price = calcPrice;
                validCart.add(item);
            }

            if (validCart.isEmpty()) {
                session.setAttribute("cartError", "Giỏ hàng hiện tại không còn sản phẩm hợp lệ.");
                response.sendRedirect(request.getContextPath() + "/pos");
                return;
            }

            session.setAttribute("cart", validCart);

            OrderEntity order = new OrderEntity();
            order.setPaymentMethod(request.getParameter("paymentMethod"));
            order.setStatus("PAID");
            
            // Add details
            order.setCustomerPhone(request.getParameter("customerPhone"));
            order.setCustomerName(request.getParameter("customerName"));
            order.setVoucherCode(request.getParameter("voucherCode"));
            
            User currentUser = (User) session.getAttribute("currentUser");
            if (currentUser != null) {
                order.setUser(currentUser);
            }

            order.setItems(new ArrayList<>());

            for (CartItem item : validCart) {
                Product product = productService.getProductById(item.productId);
                if (product == null) {
                    continue;
                }

                OrderItem orderItem = new OrderItem();
                orderItem.setProduct(product);
                orderItem.setQuantity(item.quantity);
                orderItem.setSize(item.size);
                orderItem.setOrderEntity(order);
                order.getItems().add(orderItem);
            }

            orderService.createOrder(order);
            session.removeAttribute("cart");
            session.setAttribute("cartSuccess", "Tạo đơn hàng thành công!");
            response.sendRedirect(request.getContextPath() + "/pos?ordered=1");
        } catch (Exception ex) {
            session.setAttribute("cartError", ex.getMessage());
            response.sendRedirect(request.getContextPath() + "/pos");
        }
    }

    public static class CartItem {
        public long productId;
        public String productName;
        public double price;
        public int quantity;
        public String size;

        public CartItem(long productId, String productName, double price, int quantity, String size) {
            this.productId = productId;
            this.productName = productName;
            this.price = price;
            this.quantity = quantity;
            this.size = size != null ? size : "M";
        }

        public long getProductId() { return productId; }
        public String getProductName() { return productName; }
        public double getPrice() { return price; }
        public int getQuantity() { return quantity; }
        public String getSize() { return size; }

        public double getLineTotal() {
            return price * quantity;
        }
    }
}
