<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - Không tìm thấy trang</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background-color: #f8f9fa; }
        .error-container {
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
        }
        .error-code {
            font-size: 8rem;
            font-weight: 800;
            color: #dee2e6;
            line-height: 1;
            margin-bottom: 20px;
        }
        .error-icon {
            font-size: 4rem;
            color: #ff6b6b;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="container px-4">
            <i class="bi bi-compass error-icon"></i>
            <div class="error-code">404</div>
            <h2 class="fw-bold mb-3">Ôi! Trang bạn tìm không tồn tại.</h2>
            <p class="text-muted mb-4">
                Có vẻ như đường dẫn đã bị sai hoặc trang này đã bị xóa.<br>
                Đừng lo, hãy quay lại trang chủ và tiếp tục mua sắm nhé!
            </p>
            <a href="${pageContext.request.contextPath}/store" class="btn btn-primary rounded-pill px-4 py-2 me-2">
                <i class="bi bi-house-door me-2"></i>Về cửa hàng
            </a>
            <a href="${pageContext.request.contextPath}/" class="btn btn-outline-secondary rounded-pill px-4 py-2">
                <i class="bi bi-arrow-left me-2"></i>Về hệ thống POS
            </a>
        </div>
    </div>
</body>
</html>
