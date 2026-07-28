package com.pos.web;

import com.pos.entity.OrderEntity;
import com.pos.service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.OutputStream;
import java.util.List;

import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

@WebServlet("/admin/export")
public class ExportServlet extends HttpServlet {
    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String type = request.getParameter("type");
        List<OrderEntity> orders = orderService.getAllOrders();

        if ("excel".equalsIgnoreCase(type)) {
            exportToExcel(response, orders);
        } else if ("pdf".equalsIgnoreCase(type)) {
            exportToPrintableA4(request, response, orders);
        } else {
            response.sendRedirect(request.getContextPath() + "/orders");
        }
    }

    private void exportToExcel(HttpServletResponse response, List<OrderEntity> orders) throws IOException {
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition", "attachment; filename=\"Bao_Cao_Doanh_Thu_Tra_Sua.xlsx\"");

        try (Workbook workbook = new XSSFWorkbook(); OutputStream out = response.getOutputStream()) {
            Sheet sheet = workbook.createSheet("Doanh Thu");

            // Define styles
            CellStyle headerStyle = workbook.createCellStyle();
            Font headerFont = workbook.createFont();
            headerFont.setBold(true);
            headerStyle.setFont(headerFont);
            headerStyle.setFillForegroundColor(IndexedColors.GREY_25_PERCENT.getIndex());
            headerStyle.setFillPattern(FillPatternType.SOLID_FOREGROUND);
            headerStyle.setAlignment(HorizontalAlignment.CENTER);

            CellStyle currencyStyle = workbook.createCellStyle();
            DataFormat format = workbook.createDataFormat();
            currencyStyle.setDataFormat(format.getFormat("#,##0"));

            // Create header row
            Row headerRow = sheet.createRow(0);
            String[] columns = {"Mã Đơn Hàng", "Thời Gian", "Khách Hàng", "SĐT", "Thu Ngân", "Phương Thức TT", "Mã Giảm Giá", "Số Tiền Giảm", "Tổng Tiền Thực Thu", "Trạng Thái"};
            for (int i = 0; i < columns.length; i++) {
                Cell cell = headerRow.createCell(i);
                cell.setCellValue(columns[i]);
                cell.setCellStyle(headerStyle);
            }

            // Populate data rows
            int rowNum = 1;
            for (OrderEntity order : orders) {
                Row row = sheet.createRow(rowNum++);
                
                row.createCell(0).setCellValue(order.getOrderCode());
                row.createCell(1).setCellValue(order.getCreatedAt() != null ? order.getCreatedAt().toString() : "");
                row.createCell(2).setCellValue(order.getCustomerName() != null ? order.getCustomerName() : "");
                row.createCell(3).setCellValue(order.getCustomerPhone() != null ? order.getCustomerPhone() : "");
                row.createCell(4).setCellValue(order.getUser() != null ? order.getUser().getFullName() : "");
                row.createCell(5).setCellValue(order.getPaymentMethod() != null ? order.getPaymentMethod() : "");
                row.createCell(6).setCellValue(order.getVoucherCode() != null ? order.getVoucherCode() : "");
                
                Cell discountCell = row.createCell(7);
                discountCell.setCellValue(order.getDiscountAmount());
                discountCell.setCellStyle(currencyStyle);
                
                Cell totalCell = row.createCell(8);
                totalCell.setCellValue(order.getTotalAmount());
                totalCell.setCellStyle(currencyStyle);
                
                row.createCell(9).setCellValue(order.getStatus() != null ? order.getStatus() : "");
            }

            // Auto-size columns
            for (int i = 0; i < columns.length; i++) {
                sheet.autoSizeColumn(i);
            }

            workbook.write(out);
        }
    }

    private void exportToPrintableA4(HttpServletRequest request, HttpServletResponse response, List<OrderEntity> orders)
            throws ServletException, IOException {
        request.setAttribute("orders", orders);
        request.setAttribute("dashboardSummary", orderService.getDashboardSummary());
        request.getRequestDispatcher("/admin_report_print.jsp").forward(request, response);
    }
}
