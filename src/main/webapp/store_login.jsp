<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Nhập Khách Hàng - TEA STORE</title>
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
        }

        .login-card {
            background: white;
            border-radius: 24px;
            border: none;
            padding: 40px 30px;
            box-shadow: 0 10px 30px rgba(255, 71, 126, 0.05);
            max-width: 420px;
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
    <div class="login-card">
        <h1 class="brand-logo">TEA STORE</h1>
        <p class="brand-subtitle">Đăng nhập tài khoản thành viên mua trà sữa</p>

        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2 px-3 small border-0 rounded-3 mb-3">
                <i class="bi bi-exclamation-circle-fill me-1"></i> ${error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/store/login" method="post">
            <div class="mb-3">
                <label for="phone" class="form-label fw-semibold">Số điện thoại</label>
                <input type="text" class="form-control" id="phone" name="phone" placeholder="Nhập số điện thoại đăng nhập" required autocomplete="tel">
            </div>
            <div class="mb-4">
                <label for="password" class="form-label fw-semibold">Mật khẩu</label>
                <input type="password" class="form-control" id="password" name="password" placeholder="Nhập mật khẩu" required autocomplete="current-password">
            </div>
            <button type="submit" class="btn btn-submit w-100">Đăng Nhập</button>
        </form>

        <div class="text-center mt-4 small text-muted">
            Chưa có tài khoản? <a href="${pageContext.request.contextPath}/store/signup" class="text-primary fw-bold text-decoration-none">Đăng ký thành viên →</a>
        </div>
        <div class="text-center mt-2 small">
            <a href="${pageContext.request.contextPath}/store" class="text-decoration-none text-muted">Quay lại Trang Chủ</a>
        </div>
    </div>
</body>
</html>
