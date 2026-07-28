package com.pos.web;

import com.pos.entity.Customer;
import com.pos.service.CustomerService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/customers")
public class AdminCustomerServlet extends HttpServlet {
    private final CustomerService customerService = new CustomerService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Customer> customers = customerService.getAllCustomers();
        request.setAttribute("customers", customers);
        request.setAttribute("pageTitle", "Quản lý khách hàng");
        request.getRequestDispatcher("/admin_customers.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if ("add".equals(action)) {
                String fullName = request.getParameter("fullName");
                String phone = request.getParameter("phone");
                String email = request.getParameter("email");
                String address = request.getParameter("address");

                customerService.createCustomer(fullName, phone, email, address);
                request.setAttribute("successMessage", "Đã thêm khách hàng mới thành công.");
            } else if ("update".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                String fullName = request.getParameter("fullName");
                String phone = request.getParameter("phone");
                String email = request.getParameter("email");
                String address = request.getParameter("address");

                customerService.updateCustomer(id, fullName, phone, email, address);
                request.setAttribute("successMessage", "Đã cập nhật thông tin khách hàng.");
            } else if ("delete".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                customerService.deleteCustomer(id);
                request.setAttribute("successMessage", "Đã xóa thông tin khách hàng.");
            } else {
                request.setAttribute("errorMessage", "Hành động không hợp lệ.");
            }
        } catch (Exception ex) {
            request.setAttribute("errorMessage", ex.getMessage());
        }

        doGet(request, response);
    }
}
