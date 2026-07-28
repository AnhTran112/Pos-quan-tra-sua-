<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liên Hệ Với Chúng Tôi - TEA STORE</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/store_style.css">
    <style>
        .contact-info-icon { width: 50px; height: 50px; background: rgba(255, 71, 126, 0.1); color: #ff477e; display: flex; align-items: center; justify-content: center; border-radius: 12px; font-size: 1.5rem; margin-right: 15px; }
        .map-container { height: 350px; background-color: #e9ecef; border-radius: 20px; display: flex; align-items: center; justify-content: center; color: #6c757d; }
    </style>
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom py-3 sticky-top">
    <div class="container">
        <a class="navbar-brand header-brand" href="${pageContext.request.contextPath}/store">${applicationScope.appConfig.storeName != null ? applicationScope.appConfig.storeName : 'TEA STORE'}</a>
        <div class="collapse navbar-collapse" id="storeNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-4">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/store">Trang Chủ</a></li>
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/store/contact">Liên Hệ</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container py-4">
    <div class="text-center mb-5">
        <h1 class="fw-bold text-dark mb-2">Liên Hệ Với TEA STORE</h1>
        <p class="text-muted">Chúng tôi luôn sẵn sàng lắng nghe và phục vụ bạn tốt nhất!</p>
    </div>

    <div class="row g-4">
        <div class="col-lg-5">
            <div class="card p-4 h-100">
                <h4 class="fw-bold mb-4">Thông tin liên hệ</h4>
                <div class="d-flex align-items-center mb-4">
                    <div class="contact-info-icon"><i class="bi bi-geo-alt"></i></div>
                    <div>
                        <small class="text-muted d-block">Địa chỉ cửa hàng</small>
                        <strong>Số 1 Đại Cồ Việt, Hai Bà Trưng, Hà Nội</strong>
                    </div>
                </div>
                <div class="d-flex align-items-center mb-4">
                    <div class="contact-info-icon"><i class="bi bi-telephone"></i></div>
                    <div>
                        <small class="text-muted d-block">Điện thoại đặt hàng</small>
                        <strong>1900 1234 (08:00 - 22:00)</strong>
                    </div>
                </div>
                <div class="d-flex align-items-center mb-4">
                    <div class="contact-info-icon"><i class="bi bi-envelope"></i></div>
                    <div>
                        <small class="text-muted d-block">Email phản hồi</small>
                        <strong>feedback@teastore.com</strong>
                    </div>
                </div>
                <div class="d-flex align-items-center">
                    <div class="contact-info-icon"><i class="bi bi-clock"></i></div>
                    <div>
                        <small class="text-muted d-block">Giờ mở cửa</small>
                        <strong>08:30 - 22:30 (Cả tuần)</strong>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-lg-7">
            <div class="card p-4">
                <h4 class="fw-bold mb-4">Gửi tin nhắn phản hồi</h4>
                <form action="${pageContext.request.contextPath}/store/contact" method="post">
                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            <i class="bi bi-check-circle-fill me-2"></i> ${successMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </c:if>
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="bi bi-exclamation-triangle-fill me-2"></i> ${errorMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </c:if>
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label">Tên của bạn</label>
                            <input type="text" name="name" class="form-control" placeholder="Ví dụ: Nguyễn Văn A" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Số điện thoại</label>
                            <input type="text" name="phone" class="form-control" placeholder="Ví dụ: 0987..." required>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Chủ đề phản hồi</label>
                        <input type="text" name="subject" class="form-control" placeholder="Ví dụ: Đóng góp ý kiến dịch vụ" required>
                    </div>
                    <div class="mb-4">
                        <label class="form-label">Nội dung tin nhắn</label>
                        <textarea name="message" class="form-control" rows="4" placeholder="Nhập ý kiến đóng góp của bạn tại đây..." required></textarea>
                    </div>
                    <button class="btn btn-primary w-100 py-3 rounded-pill fw-bold" type="submit">Gửi Tin Nhắn Phản Hồi</button>
                </form>
            </div>
        </div>
    </div>

    <!-- Map Mockup -->
    <div class="row mt-5">
        <div class="col-12">
            <div class="card p-2">
                <div class="map-container">
                    <div class="text-center">
                        <i class="bi bi-map-fill fs-1 text-muted"></i>
                        <h5 class="fw-bold mt-2">Bản đồ vị trí cửa hàng TEA STORE</h5>
                        <p class="small text-muted mb-0">Địa chỉ: Số 1 Đại Cồ Việt, Hai Bà Trưng, Hà Nội</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
