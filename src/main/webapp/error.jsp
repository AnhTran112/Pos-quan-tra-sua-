<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lỗi Hệ Thống</title>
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
            color: #dc3545;
            margin-bottom: 20px;
        }
        .error-details {
            max-width: 600px;
            margin: 0 auto;
            text-align: left;
            background: #fff;
            padding: 15px;
            border-radius: 8px;
            border: 1px solid #dee2e6;
            margin-top: 20px;
            font-size: 0.85rem;
            display: none; /* hidden by default to look clean to users */
        }
    </style>
    <script>
        function toggleDetails() {
            const details = document.getElementById('errorDetails');
            if (details.style.display === 'none' || details.style.display === '') {
                details.style.display = 'block';
            } else {
                details.style.display = 'none';
            }
        }
    </script>
</head>
<body>
    <div class="error-container">
        <div class="container px-4">
            <i class="bi bi-exclamation-triangle-fill error-icon"></i>
            <div class="error-code">500</div>
            <h2 class="fw-bold mb-3">Đã xảy ra lỗi hệ thống!</h2>
            <p class="text-muted mb-4">
                Hệ thống đang gặp sự cố khi xử lý yêu cầu của bạn.<br>
                Vui lòng thử lại sau hoặc liên hệ với quản trị viên.
            </p>
            <button onclick="toggleDetails()" class="btn btn-outline-danger rounded-pill px-4 py-2 me-2">
                <i class="bi bi-bug me-2"></i>Chi tiết lỗi
            </button>
            <a href="${pageContext.request.contextPath}/store" class="btn btn-primary rounded-pill px-4 py-2">
                <i class="bi bi-house-door me-2"></i>Về cửa hàng
            </a>

            <div id="errorDetails" class="error-details mt-4 shadow-sm">
                <strong class="text-danger">Exception:</strong> ${requestScope['jakarta.servlet.error.exception'] != null ? requestScope['jakarta.servlet.error.exception'] : requestScope['javax.servlet.error.exception']}<br>
                <strong class="text-danger">Message:</strong> ${requestScope['jakarta.servlet.error.message'] != null ? requestScope['jakarta.servlet.error.message'] : requestScope['javax.servlet.error.message']}<br>
                <strong class="text-danger">Status Code:</strong> ${requestScope['jakarta.servlet.error.status_code'] != null ? requestScope['jakarta.servlet.error.status_code'] : requestScope['javax.servlet.error.status_code']}<br>
                <strong class="text-danger">URI:</strong> ${requestScope['jakarta.servlet.error.request_uri'] != null ? requestScope['jakarta.servlet.error.request_uri'] : requestScope['javax.servlet.error.request_uri']}
            </div>
        </div>
    </div>
</body>
</html>
