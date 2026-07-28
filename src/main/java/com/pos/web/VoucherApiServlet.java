package com.pos.web;

import com.pos.entity.Voucher;
import com.pos.service.VoucherService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/api/voucher/check")
public class VoucherApiServlet extends HttpServlet {
    private final VoucherService voucherService = new VoucherService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("application/json; charset=UTF-8");
        
        String code = request.getParameter("code");
        String totalAmountStr = request.getParameter("totalAmount");
        
        if (code == null || code.trim().isEmpty()) {
            response.getWriter().write("{\"valid\": false, \"message\": \"Vui lòng nhập mã giảm giá\"}");
            return;
        }

        double totalAmount = 0;
        try {
            if (totalAmountStr != null) totalAmount = Double.parseDouble(totalAmountStr);
        } catch (NumberFormatException ignored) {}

        Voucher voucher = voucherService.getVoucherByCode(code.trim().toUpperCase());
        
        if (voucher == null) {
            response.getWriter().write("{\"valid\": false, \"message\": \"Mã giảm giá không tồn tại\"}");
        } else if (!voucher.isActive()) {
            response.getWriter().write("{\"valid\": false, \"message\": \"Mã giảm giá đã hết hạn hoặc bị khóa\"}");
        } else if (totalAmount < voucher.getMinOrderAmount()) {
            response.getWriter().write("{\"valid\": false, \"message\": \"Đơn hàng phải từ " + String.format("%,.0f", voucher.getMinOrderAmount()) + "đ để áp dụng mã này\"}");
        } else {
            String json = String.format("{\"valid\": true, \"code\": \"%s\", \"discountType\": \"%s\", \"discountValue\": %f, \"message\": \"Áp dụng mã thành công!\"}", 
                voucher.getCode(), voucher.getDiscountType(), voucher.getDiscountValue());
            response.getWriter().write(json);
        }
    }
}
