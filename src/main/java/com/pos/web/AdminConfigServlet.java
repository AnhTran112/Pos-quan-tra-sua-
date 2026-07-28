package com.pos.web;

import com.pos.entity.StoreConfig;
import com.pos.service.StoreConfigService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/config")
public class AdminConfigServlet extends HttpServlet {
    private final StoreConfigService configService = new StoreConfigService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        StoreConfig config = configService.getConfig();
        request.setAttribute("config", config);
        request.getRequestDispatcher("/admin_config.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            StoreConfig config = configService.getConfig();

            // Store info
            config.setStoreName(request.getParameter("storeName"));
            config.setAddress(request.getParameter("address"));
            config.setPhone(request.getParameter("phone"));
            config.setTaxCode(request.getParameter("taxCode"));
            config.setLogoUrl(request.getParameter("logoUrl"));

            // Bank / VietQR
            config.setBankName(request.getParameter("bankName"));
            config.setBankBin(request.getParameter("bankBin"));
            config.setBankAccount(request.getParameter("bankAccount"));
            config.setBankAccountName(request.getParameter("bankAccountName"));
            config.setBankTransferPrefix(request.getParameter("bankTransferPrefix"));

            // Social media
            config.setFacebookUrl(request.getParameter("facebookUrl"));
            config.setInstagramUrl(request.getParameter("instagramUrl"));
            config.setZaloUrl(request.getParameter("zaloUrl"));

            configService.updateConfig(config);

            // Update application scope config so it reflects immediately
            request.getServletContext().setAttribute("appConfig", config);

            request.setAttribute("successMessage", "Cập nhật cấu hình thành công!");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Đã xảy ra lỗi: " + e.getMessage());
        }

        // Forward back to GET
        doGet(request, response);
    }
}
