<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lịch sử đơn hàng - TEA STORE</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/store_style.css">
    <style>
        .status-badge {
            font-size: 0.85rem;
            padding: 0.4em 0.8em;
        }
    </style>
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
    <div class="d-flex align-items-center mb-4">
        <a href="${pageContext.request.contextPath}/store" class="btn btn-outline-secondary btn-sm me-3"><i class="bi bi-arrow-left"></i> Quay lại</a>
        <h2 class="fw-bold mb-0">Lịch sử đơn hàng của bạn</h2>
    </div>

    <c:if test="${empty orders}">
        <div class="alert alert-info text-center py-5">
            <i class="bi bi-bag-x display-1 text-muted mb-3 d-block"></i>
            <h5>Bạn chưa có đơn hàng nào.</h5>
            <p class="text-muted mb-4">Hãy quay lại cửa hàng và chọn cho mình thức uống yêu thích nhé!</p>
            <a href="${pageContext.request.contextPath}/store" class="btn btn-primary px-4 rounded-pill">Khám phá ngay</a>
        </div>
    </c:if>

    <c:if test="${not empty orders}">
        <div class="row g-4">
            <c:forEach var="order" items="${orders}">
                <div class="col-12 col-md-6 col-lg-4">
                    <div class="card h-100 border-0 shadow-sm rounded-4">
                        <div class="card-header bg-white border-bottom-0 pt-4 pb-0 d-flex justify-content-between align-items-center">
                            <h5 class="fw-bold text-primary mb-0">#${order.orderCode}</h5>
                            <c:choose>
                                <c:when test="${order.status == 'PENDING'}">
                                    <span class="badge bg-warning text-dark status-badge rounded-pill">Đang chờ xử lý</span>
                                </c:when>
                                <c:when test="${order.status == 'PROCESSING'}">
                                    <span class="badge bg-info text-dark status-badge rounded-pill">Đang pha chế</span>
                                </c:when>
                                <c:when test="${order.status == 'PAID' || order.status == 'COMPLETED'}">
                                    <span class="badge bg-success status-badge rounded-pill">Đã hoàn thành</span>
                                </c:when>
                                <c:when test="${order.status == 'CANCELLED'}">
                                    <span class="badge bg-danger status-badge rounded-pill">Đã hủy</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-secondary status-badge rounded-pill">${order.status}</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="card-body">
                            <p class="text-muted small mb-3">
                                <i class="bi bi-calendar3 me-1"></i> ${order.createdAt}
                            </p>
                            
                            <div class="bg-light p-3 rounded-3 mb-3">
                                <h6 class="fw-bold mb-2 small text-uppercase text-muted">Chi tiết món:</h6>
                                <ul class="list-unstyled mb-0 small">
                                    <c:forEach var="item" items="${order.items}">
                                        <li class="d-flex justify-content-between mb-1">
                                            <span>${item.quantity} x ${item.product.name} (Size ${item.size})</span>
                                            <span class="fw-medium">${item.lineTotal}đ</span>
                                        </li>
                                    </c:forEach>
                                </ul>
                            </div>

                            <div class="d-flex justify-content-between align-items-center">
                                <span class="text-muted">Tổng cộng:</span>
                                <span class="fw-bold text-danger fs-5">${order.totalAmount}đ</span>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
