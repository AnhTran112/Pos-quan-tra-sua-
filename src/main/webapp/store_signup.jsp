<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Ký Thành Viên - TEA STORE</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;800&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Outfit', sans-serif;
            background: linear-gradient(135deg, #fff2f8 0%, #f3e8ff 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px 0;
        }

        .signup-card {
            background: white;
            border-radius: 24px;
            border: none;
            padding: 40px 30px;
            box-shadow: 0 10px 30px rgba(255, 71, 126, 0.05);
            max-width: 480px;
            width: 100%;
        }

        .brand-logo {
            text-align: center;
            font-size: 2.2rem;
            font-weight: 800;
            background: linear-gradient(135deg, #ff477e, #a855f7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 5px;
            letter-spacing: -1px;
        }

        .brand-subtitle {
            text-align: center;
            color: #6c757d;
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(255, 71, 126, 0.25);
        }
    </style>
</head>
<body>
    <div class="signup-card">
        <h1 class="brand-logo">TEA STORE</h1>
        <p class="brand-subtitle">Đăng ký thành viên nhận ngập tràn ưu đãi</p>

        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2 px-3 small border-0 rounded-3 mb-3">
                <i class="bi bi-exclamation-circle-fill me-1"></i> ${error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/store/signup" method="post">
            <div class="mb-3">
                <label class="form-label fw-semibold">Họ và tên</label>
                <input type="text" class="form-control" name="fullName" value="${fullName}" placeholder="Ví dụ: Nguyễn Văn A" required>
            </div>
            <div class="row mb-3">
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Số điện thoại</label>
                    <input type="text" class="form-control" name="phone" value="${phone}" placeholder="Dùng làm tài khoản" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Email (Tùy chọn)</label>
                    <input type="email" class="form-control" name="email" value="${email}" placeholder="client@gmail.com">
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Địa chỉ giao hàng mặc định</label>
                <input type="text" class="form-control" name="address" value="${address}" placeholder="Số 1 Đại Cồ Việt, Hai Bà Trưng, HN" required>
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Mật khẩu tài khoản</label>
                <input type="password" class="form-control" name="password" placeholder="Đặt mật khẩu" required autocomplete="new-password">
            </div>
            
            <button type="submit" class="btn btn-submit w-100">Đăng Ký Thành Viên</button>
        </form>

        <div class="text-center mt-4 small text-muted">
            Đã có tài khoản? <a href="${pageContext.request.contextPath}/store/login" class="text-primary fw-bold text-decoration-none">Đăng nhập ngay →</a>
        </div>
        <div class="text-center mt-2 small">
            <a href="${pageContext.request.contextPath}/store" class="text-decoration-none text-muted">Quay lại Trang Chủ</a>
        </div>
    </div>
</body>
</html>
