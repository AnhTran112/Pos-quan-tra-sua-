<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TEA STORE - Cửa Hàng Trà Sữa Online</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/store_style.css">
</head>
<body>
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
            <!-- Customer Login State -->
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
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/store/login" class="btn btn-outline-primary btn-sm me-2 fw-semibold"><i class="bi bi-person-heart me-1"></i>Đăng nhập</a>
                </c:otherwise>
            </c:choose>

            <!-- Cart Button -->
            <button class="btn btn-light position-relative me-2" data-bs-toggle="offcanvas" data-bs-target="#cartDrawer">
                <i class="bi bi-bag-heart fs-5 text-dark"></i>
                <c:if test="${not empty sessionScope.cart}">
                    <span class="cart-badge">${sessionScope.cart.size()}</span>
                </c:if>
            </button>
        </div>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#storeNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="storeNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-4">
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/store">Trang Chủ</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/store/contact">Liên Hệ</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container py-4">
    <!-- Hero Panel -->
    <div class="hero-section">
        <div class="hero-content col-lg-8">
            <span class="badge bg-white text-danger mb-2 fw-bold px-3 py-2 rounded-pill shadow-sm">Welcome to ${applicationScope.appConfig.storeName != null ? applicationScope.appConfig.storeName : 'TEA STORE'}</span>
            <h1 class="fw-bold display-4 mb-2">Thưởng thức trà sữa ngọt ngào chuẩn vị</h1>
            <p class="fs-5 opacity-75 mb-4">Giao hàng siêu tốc trong vòng 30 phút, đặt ngay hôm nay!</p>
            <a href="#menu" class="btn btn-primary btn-lg fw-bold rounded-pill px-4">Khám phá Menu</a>
        </div>
    </div>

    <!-- Notifications -->
    <c:if test="${param.added == '1'}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-cart-check-fill me-2"></i> Đã thêm vào giỏ hàng thành công.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- Search and Categories -->
    <div class="row mb-5 align-items-center g-3" id="menu">
        <div class="col-md-7">
            <div class="d-flex flex-wrap gap-2">
                <a href="${pageContext.request.contextPath}/store" class="category-tab ${empty selectedCategoryId ? 'active' : ''}">Tất cả</a>
                <c:forEach var="cat" items="${categories}">
                    <a href="${pageContext.request.contextPath}/store?categoryId=${cat.id}" class="category-tab ${cat.id == selectedCategoryId ? 'active' : ''}">${cat.name}</a>
                </c:forEach>
            </div>
        </div>
        <div class="col-md-5">
            <form class="d-flex" action="${pageContext.request.contextPath}/store" method="get">
                <input class="form-control me-2 rounded-pill px-3" type="text" name="keyword" value="${keyword}" placeholder="Tìm trà sữa yêu thích..." />
                <button class="btn btn-primary rounded-pill px-4" type="submit">Tìm</button>
            </form>
        </div>
    </div>

    <!-- Product Cards -->
    <div class="row g-4">
        <c:forEach var="product" items="${products}">
            <div class="col-md-4 col-lg-3">
                <div class="card h-100 product-card">
                    <c:choose>
                        <c:when test="${not empty product.imageUrl}">
                            <img src="${pageContext.request.contextPath}/${product.imageUrl}" alt="${product.name}" class="card-img-top" style="height: 200px; object-fit: cover;">
                        </c:when>
                        <c:otherwise>
                            <div class="product-img-mock" style="height: 200px; display: flex; align-items: center; justify-content: center; font-size: 3rem; background-color: #f8f9fa;">
                                <c:choose>
                                    <c:when test="${product.category.name == 'Topping'}">🧋</c:when>
                                    <c:when test="${product.category.name == 'Trái cây'}">🍓</c:when>
                                    <c:otherwise>🥛</c:otherwise>
                                </c:choose>
                            </div>
                        </c:otherwise>
                    </c:choose>
                    <div class="card-body d-flex flex-column justify-content-between p-3">
                        <div>
                            <span class="text-muted small">${product.category.name}</span>
                            <h5 class="card-title fw-bold text-dark mt-1">${product.name}</h5>
                            <p class="text-muted small line-clamp-2">${product.description}</p>
                        </div>
                        <div class="mt-2">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <span class="text-danger fw-bold fs-5">${product.price}đ</span>
                                <span class="text-muted small">Tồn kho: ${product.stockQuantity}</span>
                            </div>
                            <form action="${pageContext.request.contextPath}/cart" method="post" class="d-flex flex-column gap-2">
                                <input type="hidden" name="action" value="add" />
                                <input type="hidden" name="productId" value="${product.id}" />
                                <input type="hidden" name="quantity" value="1" />
                                <input type="hidden" name="redirect" value="store" />
                                <div class="d-flex gap-2">
                                    <c:if test="${product.category.name ne 'Topping' && product.category.name ne 'Bánh ngọt'}">
                                      <select name="size" class="form-select form-select-sm w-auto rounded-pill" ${product.stockQuantity <= 0 ? 'disabled' : ''}>
                                          <option value="M">M</option>
                                          <option value="L">L (+5k)</option>
                                          <option value="XL">XL (+10k)</option>
                                      </select>
                                    </c:if>
                                    <c:if test="${product.category.name eq 'Topping' || product.category.name eq 'Bánh ngọt'}">
                                        <input type="hidden" name="size" value="M" />
                                    </c:if>
                                    <button type="submit" class="btn btn-primary w-100 rounded-pill flex-grow-1" ${product.stockQuantity <= 0 ? 'disabled' : ''}>
                                        <i class="bi bi-cart-plus me-1"></i> ${product.stockQuantity > 0 ? 'Thêm' : 'Hết'}
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
        <c:if test="${empty products}">
            <div class="col-12 text-center py-5">
                <div class="alert alert-warning py-4">Chưa có sản phẩm nào phù hợp.</div>
            </div>
        </c:if>
    </div>
</div>

<!-- Footer -->
<footer class="bg-white border-top py-4 mt-5">
    <div class="container text-center">
        <h5 class="fw-bold">${applicationScope.appConfig.storeName != null ? applicationScope.appConfig.storeName : 'TEA STORE'}</h5>
        <p class="text-muted mb-2">
            <i class="bi bi-geo-alt-fill me-1"></i> ${applicationScope.appConfig.address} <br/>
            <i class="bi bi-telephone-fill me-1"></i> ${applicationScope.appConfig.phone}
            <c:if test="${not empty applicationScope.appConfig.taxCode}">
                | MST: ${applicationScope.appConfig.taxCode}
            </c:if>
        </p>
        <div class="d-flex justify-content-center gap-3 fs-4 mt-3">
            <c:if test="${not empty applicationScope.appConfig.facebookUrl}">
                <a href="${applicationScope.appConfig.facebookUrl}" target="_blank" class="text-primary"><i class="bi bi-facebook"></i></a>
            </c:if>
            <c:if test="${not empty applicationScope.appConfig.instagramUrl}">
                <a href="${applicationScope.appConfig.instagramUrl}" target="_blank" class="text-danger"><i class="bi bi-instagram"></i></a>
            </c:if>
            <c:if test="${not empty applicationScope.appConfig.zaloUrl}">
                <a href="${applicationScope.appConfig.zaloUrl}" target="_blank" class="text-primary"><i class="bi bi-chat-dots"></i></a>
            </c:if>
        </div>
        <p class="text-muted small mt-3 mb-0">&copy; 2026 ${applicationScope.appConfig.storeName}. All rights reserved.</p>
    </div>
</footer>

<!-- Offcanvas Cart Drawer -->
<div class="offcanvas offcanvas-end" tabindex="-1" id="cartDrawer" aria-labelledby="cartDrawerLabel">
    <div class="offcanvas-header border-bottom">
        <h5 class="offcanvas-title fw-bold" id="cartDrawerLabel"><i class="bi bi-bag-heart text-danger me-2"></i>Giỏ hàng của bạn</h5>
        <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
    </div>
    <div class="offcanvas-body d-flex flex-column justify-content-between">
        <c:choose>
            <c:when test="${not empty sessionScope.cart}">
                <div class="flex-grow-1 overflow-auto">
                    <ul class="list-group list-group-flush">
                        <c:set var="grandTotal" value="0" />
                        <c:forEach var="item" items="${sessionScope.cart}">
                            <c:set var="grandTotal" value="${grandTotal + item.lineTotal}" />
                            <li class="list-group-item px-0">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div>
                                        <strong class="text-dark">${item.productName} (${item.size})</strong><br />
                                        <small class="text-muted">${item.quantity} x ${item.price}đ</small>
                                    </div>
                                    <span class="fw-bold text-dark">${item.lineTotal}đ</span>
                                </div>
                            </li>
                        </c:forEach>
                    </ul>
                </div>
                <div class="border-top pt-3">
                    <div class="d-flex justify-content-between fw-bold fs-5 mb-3">
                        <span>Tổng cộng</span>
                        <span class="text-danger">${grandTotal}đ</span>
                    </div>
                    <a href="${pageContext.request.contextPath}/store/checkout" class="btn btn-success w-100 py-3 rounded-pill fw-bold fs-5 mb-2"><i class="bi bi-credit-card me-2"></i>Tiến hành thanh toán</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="text-center py-5 flex-grow-1 d-flex flex-column justify-content-center align-items-center">
                    <i class="bi bi-cart-x text-muted fs-1 mb-3"></i>
                    <p class="text-muted">Giỏ hàng của bạn đang trống.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
