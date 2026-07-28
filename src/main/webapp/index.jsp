<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Giao diện bán hàng POS - TEA POS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/admin_style.css">
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4 py-3 shadow-sm">
    <div class="container">
        <a class="navbar-brand fs-3" href="${pageContext.request.contextPath}/pos">${applicationScope.appConfig.storeName != null ? applicationScope.appConfig.storeName : 'TEA POS'}</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-between" id="navbarNav">
            <div class="navbar-nav">
                <span class="nav-link text-white-50">Hệ thống bán hàng tại quầy</span>
            </div>
            <div class="d-flex align-items-center gap-3">
                <div class="text-end text-white">
                    <small class="d-block text-white-50">Nhân viên phục vụ</small>
                    <strong>${sessionScope.currentUser.fullName} (${sessionScope.currentUser.role})</strong>
                </div>
                <c:if test="${sessionScope.currentUser.role == 'ADMIN'}">
                    <a class="btn btn-outline-light btn-sm" href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-gear-fill me-1"></i> Admin Panel</a>
                </c:if>
                <a class="btn btn-light btn-sm" href="${pageContext.request.contextPath}/orders"><i class="bi bi-receipt me-1"></i> Đơn hàng</a>
                <a class="btn btn-danger btn-sm" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i></a>
            </div>
        </div>
    </div>
</nav>

<div class="container py-2">
    <c:if test="${param.added == '1'}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i> Đã thêm vào giỏ hàng.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${param.ordered == '1'}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i> Đơn hàng đã được tạo thành công!
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty sessionScope.cartError}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-triangle-fill me-2"></i> ${sessionScope.cartError}
            <c:remove var="cartError" scope="session" />
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty sessionScope.cartSuccess}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i> ${sessionScope.cartSuccess}
            <c:remove var="cartSuccess" scope="session" />
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- Lọc món -->
    <div class="row g-4 mb-4">
        <div class="col-12">
            <div class="card p-3 hero-panel">
                <form class="row g-3 align-items-center" action="${pageContext.request.contextPath}/pos" method="get">
                    <div class="col-md-5">
                        <div class="input-group">
                            <span class="input-group-text bg-white border-end-0"><i class="bi bi-search text-muted"></i></span>
                            <input class="form-control border-start-0" type="text" name="keyword" value="${keyword}" placeholder="Tìm món trà sữa..." />
                        </div>
                    </div>
                    <div class="col-md-4">
                        <select class="form-select" name="categoryId">
                            <option value="">Tất cả danh mục</option>
                            <c:forEach var="cat" items="${categories}">
                                <option value="${cat.id}" ${cat.id == selectedCategoryId ? 'selected' : ''}>${cat.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-3 d-flex gap-2">
                        <button class="btn btn-primary flex-grow-1" type="submit">Lọc menu</button>
                        <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/pos">Xóa lọc</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Thực đơn & Giỏ hàng -->
    <div class="row g-4">
        <div class="col-lg-8">
            <div class="card p-4">
                <h4 class="fw-bold mb-3 text-dark"><i class="bi bi-cup-straw text-primary me-2"></i>Thực đơn sản phẩm</h4>
                <div class="row row-cols-1 row-cols-md-2 g-3">
                    <c:choose>
                        <c:when test="${not empty products}">
                            <c:forEach var="product" items="${products}">
                                <div class="col">
                                    <div class="card h-100 product-card">
                                        <c:if test="${not empty product.imageUrl}">
                                            <img src="${pageContext.request.contextPath}/${product.imageUrl}" class="card-img-top" alt="${product.name}" style="height: 150px; object-fit: cover; border-bottom: 1px solid #eee;">
                                        </c:if>
                                        <div class="card-body d-flex flex-column justify-content-between">
                                            <div>
                                                <span class="badge bg-light text-primary border-primary border badge-cat mb-2">${product.category.name}</span>
                                                <h5 class="card-title fw-bold text-dark mt-1">${product.name}</h5>
                                                <p class="text-muted small mb-2">${product.description}</p>
                                                <p class="text-danger fw-bold fs-5 mb-3">${product.price}đ</p>
                                            </div>
                                            <div>
                                                <div class="d-flex justify-content-between text-muted small mb-3">
                                                    <span>Tồn kho: <strong>${product.stockQuantity}</strong></span>
                                                    <span>Trạng thái: <strong>${product.stockQuantity > 0 ? 'Còn hàng' : 'Hết hàng'}</strong></span>
                                                </div>
                                                <form action="${pageContext.request.contextPath}/cart" method="post" class="row g-2 align-items-end">
                                                    <input type="hidden" name="action" value="add" />
                                                    <input type="hidden" name="productId" value="${product.id}" />
                                                    <input type="hidden" name="redirect" value="pos" />
                                                    <c:if test="${product.category.name ne 'Topping' && product.category.name ne 'Bánh ngọt'}">
                                                      <div class="col-12 mb-2">
                                                          <select name="size" class="form-select form-select-sm" ${product.stockQuantity <= 0 ? 'disabled' : ''}>
                                                              <option value="M">Size M (Giá gốc)</option>
                                                              <option value="L">Size L (+5.000đ)</option>
                                                              <option value="XL">Size XL (+10.000đ)</option>
                                                          </select>
                                                      </div>
                                                    </c:if>
                                                    <c:if test="${product.category.name eq 'Topping' || product.category.name eq 'Bánh ngọt'}">
                                                          <input type="hidden" name="size" value="M" />
                                                    </c:if>
                                                    <div class="col-6">
                                                        <input type="number" name="quantity" class="form-control form-control-sm" value="1" min="1" max="${product.stockQuantity}" required ${product.stockQuantity <= 0 ? 'disabled' : ''} />
                                                    </div>
                                                    <div class="col-6">
                                                        <button type="submit" class="btn btn-primary btn-sm w-100" ${product.stockQuantity <= 0 ? 'disabled' : ''}><i class="bi bi-cart-plus-fill me-1"></i>Thêm</button>
                                                    </div>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="col-12"><div class="alert alert-warning mb-0">Không tìm thấy sản phẩm nào phù hợp.</div></div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <!-- Giỏ hàng checkout bên phải -->
        <div class="col-lg-4">
            <div class="card p-4 cart-sticky">
                <h4 class="fw-bold mb-3 text-dark"><i class="bi bi-cart4 text-success me-2"></i>Giỏ hàng hiện tại</h4>
                <c:choose>
                    <c:when test="${not empty sessionScope.cart}">
                        <ul class="list-group list-group-flush mb-3">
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
                        
                        <div class="border-top pt-3">
                            <div class="d-flex justify-content-between fw-bold fs-5 mb-3 text-dark">
                                <span>Tạm tính</span>
                                <span>${grandTotal}đ</span>
                            </div>
                            
                            <!-- Checkout Form -->
                            <form action="${pageContext.request.contextPath}/cart" method="post" id="checkoutForm">
                                <input type="hidden" name="action" value="checkout" />
                                
                                <div class="mb-3">
                                    <label class="form-label small fw-bold">Thông tin khách hàng</label>
                                    <select class="form-select form-select-sm mb-2" id="customerSelect" onchange="autoFillCustomer()">
                                        <option value="">-- Chọn khách hàng thành viên --</option>
                                        <c:forEach var="cust" items="${customers}">
                                            <option value="${cust.phone}" data-name="${cust.fullName}">${cust.fullName} (${cust.phone})</option>
                                        </c:forEach>
                                    </select>
                                    <input type="text" name="customerPhone" id="customerPhone" class="form-control form-control-sm mb-2" placeholder="Số điện thoại khách..." required />
                                    <input type="text" name="customerName" id="customerName" class="form-control form-control-sm" placeholder="Tên khách hàng..." />
                                </div>

                                <div class="mb-3">
                                    <label class="form-label small fw-bold">Mã giảm giá (Voucher)</label>
                                    <div class="input-group input-group-sm">
                                        <select class="form-select" id="voucherSelect" name="voucherCode">
                                            <option value="">-- Áp dụng mã giảm giá --</option>
                                            <c:forEach var="v" items="${vouchers}">
                                                <c:if test="${v.active}">
                                                    <option value="${v.code}">${v.code} (Giảm ${v.discountValue}${v.discountType == 'PERCENTAGE' ? '%' : 'đ'} - Đơn từ ${v.minOrderAmount}đ)</option>
                                                </c:if>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label small fw-bold">Hình thức thanh toán</label>
                                    <select name="paymentMethod" class="form-select form-select-sm mb-2">
                                        <option value="Tiền mặt">Tiền mặt</option>
                                        <option value="Chuyển khoản">Chuyển khoản</option>
                                        <option value="MoMo">Ví MoMo</option>
                                    </select>
                                </div>
                                
                                <button type="submit" class="btn btn-success w-100 fw-bold py-2 fs-5 mt-2"><i class="bi bi-cash-coin me-1"></i>Thanh toán & In hóa đơn</button>
                            </form>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-light border mb-0 text-center py-4">
                            <i class="bi bi-cart-x text-muted fs-1 d-block mb-2"></i>
                            <span class="text-muted small">Giỏ hàng đang trống. Hãy thêm trà sữa từ thực đơn bên trái.</span>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<script>
    function autoFillCustomer() {
        var select = document.getElementById("customerSelect");
        var selectedOption = select.options[select.selectedIndex];
        var phone = selectedOption.value;
        var name = selectedOption.getAttribute("data-name");
        
        if(phone) {
            document.getElementById("customerPhone").value = phone;
            document.getElementById("customerName").value = name;
        } else {
            document.getElementById("customerPhone").value = "";
            document.getElementById("customerName").value = "";
        }
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
