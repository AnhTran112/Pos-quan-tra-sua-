package com.pos.web;

import com.pos.service.CustomerService;
import com.pos.service.OrderService;
import com.pos.service.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/dashboard")
public class AdminAnalyticsServlet extends HttpServlet {
    private final OrderService orderService = new OrderService();
    private final CustomerService customerService = new CustomerService();
    private final ProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // General Stats
        long totalOrders = orderService.getTotalOrders();
        double totalRevenue = orderService.getTotalRevenue();
        int totalCustomers = customerService.getAllCustomers().size();
        int totalProducts = productService.getAllProducts().size();

        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("totalCustomers", totalCustomers);
        request.setAttribute("totalProducts", totalProducts);

        // Charts Data
        List<Object[]> revenueData = orderService.getRevenueByDate(7); // Last 7 active days
        List<Object[]> statusData = orderService.getOrderStatusCounts();

        // Build JSON manually
        StringBuilder revenueJson = new StringBuilder("[");
        for (int i = 0; i < revenueData.size(); i++) {
            Object[] row = revenueData.get(i);
            revenueJson.append("[\"").append(row[0]).append("\",").append(row[1]).append("]");
            if (i < revenueData.size() - 1) revenueJson.append(",");
        }
        revenueJson.append("]");

        StringBuilder statusJson = new StringBuilder("[");
        for (int i = 0; i < statusData.size(); i++) {
            Object[] row = statusData.get(i);
            statusJson.append("[\"").append(row[0]).append("\",").append(row[1]).append("]");
            if (i < statusData.size() - 1) statusJson.append(",");
        }
        statusJson.append("]");

        request.setAttribute("revenueDataJson", revenueJson.toString());
        request.setAttribute("statusDataJson", statusJson.toString());

        request.setAttribute("pageTitle", "Tổng quan (Analytics)");
        request.getRequestDispatcher("/admin_analytics.jsp").forward(request, response);
    }
}
