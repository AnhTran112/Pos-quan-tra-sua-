<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thông tin tài khoản - TEA STORE</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/store_style.css">
</head>
<body class="bg-light">
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom py-3 sticky-top">
    <div class="container">
        <a class="navbar-brand header-brand" href="${pageContext.request.contextPath}/store">
            <c:if test="${not empty applicationScope.appConfig.logoUrl}">
                <img src="${applicationScope.appConfig.logoUrl}" alt="Logo" height="30" class="d-inline-block align-text-top me-2">
            </c:if>
            ${applicationScope.appConfig.storeName != null ? applicationScope.appConfig.storeName : 'TEA STORE'}
        </a>
        <div class="d-flex order-lg-last align-items-center gap-2 flex-wrap">
            <c:choose>
                <c:when test="${not empty sessionScope.currentCustomer}">
                    <div class="dropdown me-2">
                        <button class="btn btn-light dropdown-toggle btn-sm fw-semibold" type="button" data-bs-toggle="dropdown">
                            <i class="bi bi-person-heart text-danger me-1"></i>${sessionScope.currentCustomer.fullName}
                        </button>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><span class="dropdown-item-text text-muted small">Tài khoản: ${sessionScope.currentCustomer.phone}</span></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/store/profile"><i class="bi bi-person me-1"></i> Thông tin tài khoản</a></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/store/orders"><i class="bi bi-clock-history me-1"></i> Lịch sử đơn hàng</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/store/logout"><i class="bi bi-box-arrow-right me-1"></i> Đăng xuất</a></li>
                        </ul>
                    </div>
                </c:when>
            </c:choose>
        </div>
    </div>
</nav>

<!-- Main Content -->
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-12 col-md-8 col-lg-6">
            <div class="d-flex align-items-center mb-4">
                <a href="${pageContext.request.contextPath}/store" class="btn btn-outline-secondary btn-sm me-3"><i class="bi bi-arrow-left"></i> Quay lại</a>
                <h2 class="fw-bold mb-0">Thông tin tài khoản</h2>
            </div>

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

            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body p-4 p-md-5">
                    <form action="${pageContext.request.contextPath}/store/profile" method="post">
                        <div class="mb-3">
                            <label for="phone" class="form-label fw-semibold text-muted small">Số điện thoại đăng nhập</label>
                            <input type="text" class="form-control bg-light" id="phone" name="phone" value="${sessionScope.currentCustomer.phone}" readonly>
                            <div class="form-text">Số điện thoại không thể thay đổi sau khi đăng ký.</div>
                        </div>

                        <div class="mb-3">
                            <label for="fullName" class="form-label fw-semibold">Họ và tên <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="fullName" name="fullName" value="${sessionScope.currentCustomer.fullName}" required>
                        </div>

                        <div class="mb-3">
                            <label for="email" class="form-label fw-semibold">Email</label>
                            <input type="email" class="form-control" id="email" name="email" value="${sessionScope.currentCustomer.email}">
                        </div>

                        <div class="mb-4">
                            <label for="address" class="form-label fw-semibold">Địa chỉ giao hàng mặc định</label>
                            <textarea class="form-control" id="address" name="address" rows="3">${sessionScope.currentCustomer.address}</textarea>
                        </div>

                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary rounded-pill py-2 fw-semibold">
                                <i class="bi bi-save me-1"></i> Lưu thay đổi
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
