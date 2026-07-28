package com.pos.web;

import com.pos.entity.OrderEntity;
import com.pos.service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/orders")
public class OrdersServlet extends HttpServlet {
    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        loadOrdersPage(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            if ("updateStatus".equals(action)) {
                Long orderId = Long.parseLong(request.getParameter("orderId"));
                String status = request.getParameter("status");
                orderService.updateStatus(orderId, status);
                request.setAttribute("successMessage", "Đã cập nhật trạng thái đơn hàng.");
            } else {
                request.setAttribute("errorMessage", "Hành động không hợp lệ.");
            }
        } catch (Exception ex) {
            request.setAttribute("errorMessage", ex.getMessage());
        }

        loadOrdersPage(request, response);
    }

    private void loadOrdersPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<OrderEntity> orders = orderService.getAllOrders();

        request.setAttribute("orders", orders);
        request.setAttribute("dashboardSummary", orderService.getDashboardSummary());
        request.setAttribute("pageTitle", "Lịch sử đơn hàng");
        request.getRequestDispatcher("/orders.jsp").forward(request, response);
    }
}
