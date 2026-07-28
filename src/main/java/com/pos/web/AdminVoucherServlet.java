package com.pos.web;

import com.pos.entity.Voucher;
import com.pos.service.VoucherService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@WebServlet("/admin/vouchers")
public class AdminVoucherServlet extends HttpServlet {
    private final VoucherService voucherService = new VoucherService();
    private static final DateTimeFormatter DATE_TIME_FORMATTER = DateTimeFormatter.ISO_LOCAL_DATE_TIME;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Voucher> vouchers = voucherService.getAllVouchers();
        request.setAttribute("vouchers", vouchers);
        request.setAttribute("pageTitle", "Quản lý voucher");
        request.getRequestDispatcher("/admin_vouchers.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if ("add".equals(action)) {
                String code = request.getParameter("code");
                String discountType = request.getParameter("discountType");
                double discountValue = Double.parseDouble(request.getParameter("discountValue"));
                double minOrderAmount = Double.parseDouble(request.getParameter("minOrderAmount"));
                String expiryStr = request.getParameter("expiryDate"); // format: yyyy-MM-ddTHH:mm
                
                LocalDateTime expiryDate = null;
                if (expiryStr != null && !expiryStr.isBlank()) {
                    expiryDate = LocalDateTime.parse(expiryStr);
                }

                voucherService.createVoucher(code, discountType, discountValue, minOrderAmount, expiryDate);
                request.setAttribute("successMessage", "Đã thêm voucher mới thành công.");
            } else if ("update".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                String code = request.getParameter("code");
                String discountType = request.getParameter("discountType");
                double discountValue = Double.parseDouble(request.getParameter("discountValue"));
                double minOrderAmount = Double.parseDouble(request.getParameter("minOrderAmount"));
                String expiryStr = request.getParameter("expiryDate");
                boolean active = request.getParameter("active") != null;

                LocalDateTime expiryDate = null;
                if (expiryStr != null && !expiryStr.isBlank()) {
                    expiryDate = LocalDateTime.parse(expiryStr);
                }

                voucherService.updateVoucher(id, code, discountType, discountValue, minOrderAmount, expiryDate, active);
                request.setAttribute("successMessage", "Đã cập nhật voucher thành công.");
            } else if ("delete".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                voucherService.deleteVoucher(id);
                request.setAttribute("successMessage", "Đã xóa voucher thành công.");
            } else {
                request.setAttribute("errorMessage", "Hành động không hợp lệ.");
            }
        } catch (Exception ex) {
            request.setAttribute("errorMessage", ex.getMessage());
        }

        doGet(request, response);
    }
}
