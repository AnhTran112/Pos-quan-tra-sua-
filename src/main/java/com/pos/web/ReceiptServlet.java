package com.pos.web;

import com.pos.entity.OrderEntity;
import com.pos.service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/orders/print")
public class ReceiptServlet extends HttpServlet {
    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idParam = request.getParameter("id");
            if (idParam == null || idParam.isBlank()) {
                throw new IllegalArgumentException("Thiếu mã đơn hàng để in hóa đơn.");
            }
            long id = Long.parseLong(idParam);
            OrderEntity order = orderService.getAllOrders().stream()
                    .filter(o -> o.getId().equals(id))
                    .findFirst()
                    .orElse(null);

            if (order == null) {
                throw new IllegalArgumentException("Không tìm thấy đơn hàng.");
            }

            request.setAttribute("order", order);
            request.getRequestDispatcher("/receipt.jsp").forward(request, response);
        } catch (Exception ex) {
            response.getWriter().println("Lỗi: " + ex.getMessage());
        }
    }
}
