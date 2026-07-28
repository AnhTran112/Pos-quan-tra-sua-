package com.pos.web;

import com.pos.entity.Customer;
import com.pos.service.CustomerService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet({"/store/login", "/store/signup", "/store/logout"})
public class StoreAuthServlet extends HttpServlet {
    private final CustomerService customerService = new CustomerService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/store/logout".equals(path)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.removeAttribute("currentCustomer");
            }
            response.sendRedirect(request.getContextPath() + "/store");
            return;
        }

        // Already logged in?
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("currentCustomer") != null) {
            response.sendRedirect(request.getContextPath() + "/store");
            return;
        }

        if ("/store/login".equals(path)) {
            request.getRequestDispatcher("/store_login.jsp").forward(request, response);
        } else if ("/store/signup".equals(path)) {
            request.getRequestDispatcher("/store_signup.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/store/login".equals(path)) {
            processLogin(request, response);
        } else if ("/store/signup".equals(path)) {
            processSignup(request, response);
        }
    }

    private void processLogin(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");

        Customer customer = customerService.authenticateCustomer(phone, password);
        if (customer != null) {
            HttpSession session = request.getSession(true);
            session.setAttribute("currentCustomer", customer);
            response.sendRedirect(request.getContextPath() + "/store");
        } else {
            request.setAttribute("error", "Số điện thoại hoặc mật khẩu không chính xác.");
            request.getRequestDispatcher("/store_login.jsp").forward(request, response);
        }
    }

    private void processSignup(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String password = request.getParameter("password");

        try {
            Customer customer = customerService.registerCustomer(fullName, phone, email, address, password);
            HttpSession session = request.getSession(true);
            session.setAttribute("currentCustomer", customer);
            response.sendRedirect(request.getContextPath() + "/store");
        } catch (Exception ex) {
            request.setAttribute("error", ex.getMessage());
            request.setAttribute("fullName", fullName);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("address", address);
            request.getRequestDispatcher("/store_signup.jsp").forward(request, response);
        }
    }
}
