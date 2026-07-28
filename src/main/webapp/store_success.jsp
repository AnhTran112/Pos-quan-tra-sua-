<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đặt Hàng Thành Công - TEA STORE</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/store_style.css">
    <style>
        .success-icon { width: 80px; height: 80px; background: rgba(34, 197, 94, 0.1); color: #22c55e; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 3rem; margin: 0 auto 25px auto; }
    </style>
</head>
<body>
<div class="container p-3">
    <div class="card p-5 mx-auto">
        <div class="success-icon"><i class="bi bi-patch-check-fill"></i></div>
        <h2 class="fw-bold text-dark mb-2">Đặt Hàng Thành Công!</h2>
        <p class="text-muted mb-4">Cảm ơn bạn đã lựa chọn mua trà sữa tại ${applicationScope.appConfig.storeName != null ? applicationScope.appConfig.storeName : 'TEA STORE'}. Đơn hàng của bạn đã được tiếp nhận thành công.</p>
        
        <div class="bg-light p-3 rounded-4 mb-4">
            <span class="text-muted d-block small mb-1">Mã đơn hàng của bạn</span>
            <h4 class="fw-bold text-dark mb-0"><code>${param.orderCode}</code></h4>
        </div>

        <p class="small text-muted mb-4"><i class="bi bi-clock me-1"></i>Thời gian giao hàng dự kiến: <strong>20 - 30 phút</strong></p>

        <div class="d-grid gap-2">
            <a href="${pageContext.request.contextPath}/store" class="btn btn-primary btn-lg rounded-pill fw-semibold mt-2"><i class="bi bi-house-door me-2"></i>Tiếp tục mua hàng</a>
        </div>
    </div>
</div>
</body>
</html>
