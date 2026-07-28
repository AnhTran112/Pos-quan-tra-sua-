# POS Trà Sữa (JSP + Servlet + Hibernate)

## Cách chạy
1. Cài MySQL và đảm bảo database `milktea_pos` đã tồn tại.
2. Chạy script `mysql/Schemas.sql` trong MySQL Workbench hoặc MySQL CLI để tạo bảng và dữ liệu mẫu.
3. Nếu cần, cập nhật username/password trong `src/main/resources/hibernate.cfg.xml`.
4. Chạy:
   mvn clean package
5. Deploy file WAR vào Tomcat 10.x.
6. Mở: http://localhost:8080/pos-tra-sua/pos

## Tính năng chính
- Menu trà sữa + giỏ hàng + thanh toán
- Quản lý sản phẩm (/admin)
- Lịch sử đơn hàng + cập nhật trạng thái (/orders)
- Dashboard tổng đơn, doanh thu và top bán chạy
