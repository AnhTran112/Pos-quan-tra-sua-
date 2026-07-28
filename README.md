# 🧋 TEA POS SYSTEM

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=java&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-007396?style=for-the-badge&logo=java&logoColor=white)
![Hibernate](https://img.shields.io/badge/Hibernate-59666C?style=for-the-badge&logo=Hibernate&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-563D7C?style=for-the-badge&logo=bootstrap&logoColor=white)
![Maven](https://img.shields.io/badge/Maven-C71A36?style=for-the-badge&logo=apachemaven&logoColor=white)

Hệ thống quản lý điểm bán hàng (POS - Point of Sale) chuyên nghiệp dành cho cửa hàng Trà Sữa/Cà phê. 
Dự án được xây dựng với kiến trúc chuẩn MVC, giao diện hiện đại và tối ưu trải nghiệm người dùng (UX/UI).

---

## 🌟 Chức Năng Nổi Bật

### 1. Giao Diện Bán Hàng (POS - Dành Cho Nhân Viên)
- Giao diện trực quan, dễ thao tác giúp order món nhanh chóng.
- Phân loại sản phẩm thông minh (Trà sữa, Trái cây, Cà phê, Đá xay, Bánh ngọt...).
- Hiển thị hình ảnh sản phẩm sắc nét, sinh động.
- Quản lý Giỏ hàng (Cart) và tự động tính toán tổng tiền chính xác.
- Tạo và lưu trữ Đơn hàng (Order) vào cơ sở dữ liệu.

### 2. Quản Trị Hệ Thống (Admin Dashboard)
- **Quản lý Sản phẩm:** Thêm, Sửa, Xóa, Cập nhật kho, thay đổi giá, hình ảnh món ăn.
- **Quản lý Danh mục:** Tổ chức các nhóm đồ uống hợp lý.
- **Quản lý Đơn hàng:** Theo dõi tình trạng (Pending, Completed, Cancelled) và xử lý đơn.
- **Thống kê & Báo cáo:** Biểu đồ doanh thu trực quan, phân tích top món ăn bán chạy nhất.
- **Quản lý Khách hàng:** Lưu trữ thông tin hội viên/khách hàng thiết yếu.
- **Cấu hình Cửa hàng:** Linh hoạt thay đổi Logo, Tên quán, Địa chỉ, Thông tin Ngân hàng (Mã QR thanh toán), Link MXH (Facebook, Zalo).

### 3. Cửa Hàng Online (Dành Cho Khách Hàng)
- Giao diện đặt hàng dành riêng cho khách tự mua hàng.
- Tích hợp giỏ hàng, tùy chọn Size món ăn (ẩn Size cho các loại Topping và Bánh ngọt).
- Đăng ký / Đăng nhập tài khoản nhanh chóng.
- **Thông tin tài khoản:** Khách hàng có thể dễ dàng quản lý và cập nhật thông tin cá nhân, địa chỉ giao hàng.
- **Lịch sử đơn hàng:** Hỗ trợ khách hàng theo dõi sát sao tình trạng các đơn hàng của mình (Đang chờ, Đang pha chế, Đã hoàn thành).

### 4. Hệ Thống & Bảo Mật Nâng Cao
- **Xác thực và Phân quyền:** Sử dụng AuthFilter để bảo vệ tuyệt đối các trang quản trị, bắt buộc đăng nhập để truy cập trang POS/Admin.
- **Trang báo lỗi chuyên nghiệp (Custom Error Pages):** Xử lý ngoại lệ với trang thông báo 404 (Không tìm thấy trang) & 500 (Lỗi hệ thống) có giao diện đẹp mắt, thân thiện.
- **Validation Server-side:** Kiểm tra và ràng buộc dữ liệu chặt chẽ ở mặt Backend (chống nhập sai tên, số lượng âm, giá trị âm), đảm bảo dữ liệu luôn an toàn 100%.

---

## 🛠️ Công Nghệ Sử Dụng

- **Ngôn ngữ:** Java 17
- **Frontend:** HTML5, CSS3, JavaScript, Bootstrap 5, Chart.js, SweetAlert2.
- **Backend:** Java Servlet, JSP (Jakarta EE 10).
- **ORM & Database:** Hibernate 6, MySQL 8.
- **Build Tool & Server:** Maven, Apache Tomcat 10.x (chạy trực tiếp bằng Cargo Plugin).

---

## 🚀 Hướng Dẫn Cài Đặt & Chạy Dự Án

### Yêu Cầu Hệ Thống
- **JDK 17** trở lên
- **Maven** (3.6+)
- **MySQL Server** (8.0+)
- Bất kỳ IDE nào (IntelliJ IDEA, Eclipse, VS Code...)

### Các Bước Triển Khai
1. **Thiết lập Cơ Sở Dữ Liệu:**
   - Mở MySQL và tạo một database mới (nếu chưa có).
   - Mở file `mysql/Schemas.sql` bằng MySQL Workbench/DBeaver.
   - Chạy toàn bộ script để tự động tạo các bảng, khởi tạo dữ liệu mẫu và đường dẫn ảnh sản phẩm.
   - *(Lưu ý: Dữ liệu mẫu đã bao gồm 44 hình ảnh thức uống cực kỳ đẹp mắt được chuẩn bị sẵn trong project).*

2. **Cấu hình Kết Nối (Database Connection):**
   - Mở file cấu hình tại `src/main/resources/hibernate.cfg.xml`.
   - Kiểm tra và sửa lại `connection.username` và `connection.password` sao cho khớp với tài khoản MySQL trên máy của bạn (Mặc định: root / root).

3. **Biên Dịch & Khởi Động Server:**
   - Mở Terminal (Command Prompt / PowerShell) tại thư mục gốc của dự án.
   - Chạy lệnh build project:
     ```bash
     mvn clean package
     ```
   - Chạy server Tomcat tích hợp:
     ```bash
     mvn cargo:run
     ```
   *(Nếu bạn không dùng Cargo, bạn có thể copy file `target/pos-tra-sua-1.0.0.war` bỏ vào thư mục `webapps` của Tomcat 10 và khởi động lại Tomcat).*

4. **Truy Cập Ứng Dụng:**
   - Trang bán hàng (POS): `http://localhost:8080/pos-tra-sua/pos` (Hoặc trang gốc `http://localhost:8080/pos-tra-sua/`)
   - Trang quản lý (Admin): `http://localhost:8080/pos-tra-sua/admin`
   - Bảng điều khiển cửa hàng: `http://localhost:8080/pos-tra-sua/store`

---

## 🔑 Tài Khoản Đăng Nhập Mặc Định

Để truy cập các chức năng quản trị, bạn có thể sử dụng tài khoản mẫu:
- **Tên đăng nhập:** `admin`
- **Mật khẩu:** `123456`
- **Vai trò (Role):** ADMIN

---

## 👨‍🎓 Thông Tin Sinh Viên Thực Hiện

*Vui lòng điền thông tin của bạn vào đây trước khi nộp bài:*

- **Họ và tên:** [Điền Tên Của Bạn]
- **Mã sinh viên:** [Điền MSSV]
- **Lớp / Khóa:** [Điền Lớp]
- **Môn học:** [Điền Tên Môn Học]
- **Giảng viên hướng dẫn:** [Điền Tên GVHD]

---
*Cảm ơn đã xem qua dự án! Chúc bạn đạt điểm tối đa! 🎉*
