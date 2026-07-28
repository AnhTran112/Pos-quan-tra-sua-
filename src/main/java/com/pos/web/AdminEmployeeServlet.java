package com.pos.web;

import com.pos.entity.User;
import com.pos.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/employees")
public class AdminEmployeeServlet extends HttpServlet {
    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<User> employees = userService.getAllUsers();
        request.setAttribute("employees", employees);
        request.setAttribute("pageTitle", "Quản lý nhân viên");
        request.getRequestDispatcher("/admin_employees.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if ("add".equals(action)) {
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                String role = request.getParameter("role");
                String fullName = request.getParameter("fullName");

                userService.createUser(username, password, role, fullName);
                request.setAttribute("successMessage", "Đã thêm nhân viên mới.");
            } else if ("update".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                String role = request.getParameter("role");
                String fullName = request.getParameter("fullName");

                userService.updateUser(id, username, password, role, fullName);
                request.setAttribute("successMessage", "Đã cập nhật thông tin nhân viên.");
            } else if ("delete".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                
                // Prevent deleting own account
                User currentUser = (User) request.getSession().getAttribute("currentUser");
                if (currentUser != null && currentUser.getId().equals(id)) {
                    throw new IllegalArgumentException("Không thể tự xóa tài khoản của chính mình.");
                }

                userService.deleteUser(id);
                request.setAttribute("successMessage", "Đã xóa nhân viên.");
            } else {
                request.setAttribute("errorMessage", "Hành động không hợp lệ.");
            }
        } catch (Exception ex) {
            request.setAttribute("errorMessage", ex.getMessage());
        }

        doGet(request, response);
    }
}
