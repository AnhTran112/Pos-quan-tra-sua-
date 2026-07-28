<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh Toán Đơn Hàng - TEA STORE</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/store_style.css">
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom py-3 mb-4">
    <div class="container">
        <a class="navbar-brand header-brand" href="${pageContext.request.contextPath}/store">${applicationScope.appConfig.storeName != null ? applicationScope.appConfig.storeName : 'TEA STORE'}</a>
        <a href="${pageContext.request.contextPath}/store" class="btn btn-outline-secondary btn-sm"><i class="bi bi-arrow-left"></i> Quay lại cửa hàng</a>
    </div>
</nav>

<div class="container py-2">
    <h2 class="fw-bold text-dark mb-4">Thanh toán đơn hàng</h2>

    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-triangle-fill me-2"></i> ${errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row g-4">
        <!-- Form điền thông tin -->
        <div class="col-lg-7">
            <div class="card p-4">
                <h4 class="fw-bold mb-4 text-dark"><i class="bi bi-geo-alt-fill text-danger me-2"></i>Thông tin nhận hàng</h4>
                <form action="${pageContext.request.contextPath}/store/checkout" method="post" id="checkoutForm">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Họ và tên người nhận</label>
                        <input type="text" class="form-control py-2" name="fullName" value="${sessionScope.currentCustomer.fullName}" placeholder="Ví dụ: Nguyễn Văn A" required />
                    </div>
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Số điện thoại liên hệ</label>
                            <input type="text" class="form-control py-2" name="phone" value="${sessionScope.currentCustomer.phone}" placeholder="Ví dụ: 0987654321" required />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Địa chỉ Email (Không bắt buộc)</label>
                            <input type="email" class="form-control py-2" name="email" value="${sessionScope.currentCustomer.email}" placeholder="Ví dụ: customer@gmail.com" />
                        </div>
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold">Địa chỉ giao hàng</label>
                        <input type="text" class="form-control py-2" name="address" value="${sessionScope.currentCustomer.address}" placeholder="Ví dụ: Số 1 Đại Cồ Việt, Hai Bà Trưng, Hà Nội" required />
                    </div>

                    <h4 class="fw-bold mb-3 text-dark"><i class="bi bi-credit-card-fill text-primary me-2"></i>Phương thức thanh toán</h4>
                    <div class="mb-4">
                        <div class="form-check border p-3 rounded-3 mb-2 d-flex align-items-center">
                            <input class="form-check-input ms-0 me-3" type="radio" name="paymentMethod" id="payCOD" value="COD" checked>
                            <label class="form-check-label w-100" for="payCOD">
                                <strong>Thanh toán khi nhận hàng (COD)</strong><br/>
                                <span class="text-muted small">Thanh toán bằng tiền mặt khi shipper giao trà sữa tới.</span>
                            </label>
                        </div>
                        <div class="form-check border p-3 rounded-3 mb-2 d-flex align-items-center">
                            <input class="form-check-input ms-0 me-3" type="radio" name="paymentMethod" id="payTransfer" value="Chuyển khoản">
                            <label class="form-check-label w-100" for="payTransfer">
                                <strong>Chuyển khoản qua tài khoản ngân hàng (VietQR)</strong><br/>
                                <span class="text-muted small">Hiển thị thông tin tài khoản và mã QR để chuyển khoản.</span>
                            </label>
                        </div>
                        <div class="form-check border p-3 rounded-3 mb-2 d-flex align-items-center">
                            <input class="form-check-input ms-0 me-3" type="radio" name="paymentMethod" id="payMomo" value="MoMo">
                            <label class="form-check-label w-100" for="payMomo">
                                <strong>Thanh toán qua Ví điện tử MoMo</strong><br/>
                                <span class="text-muted small">Quét mã QR MoMo và xác nhận thanh toán trực tuyến.</span>
                            </label>
                        </div>
                    </div>

                    <!-- Discount code input -->
                    <h4 class="fw-bold mb-3 text-dark"><i class="bi bi-ticket-perforated-fill text-warning me-2"></i>Mã giảm giá</h4>
                    <div class="mb-4">
                        <div class="input-group">
                            <input type="text" class="form-control" id="voucherCodeInput" placeholder="Nhập mã giảm giá (nếu có)">
                            <button class="btn btn-outline-secondary fw-semibold" type="button" id="applyVoucherBtn" onclick="applyVoucherClient()">Áp dụng</button>
                        </div>
                        <div id="voucherMessage" class="small mt-2"></div>
                        <input type="hidden" name="voucherCode" id="hiddenVoucherCode" value="">
                    </div>

                    <button type="submit" class="btn btn-primary w-100 py-3 rounded-pill fs-5"><i class="bi bi-bag-check-fill me-2"></i>Đặt Mua Ngay</button>
                </form>
            </div>
        </div>

        <!-- Tóm tắt đơn hàng bên phải -->
        <div class="col-lg-5">
            <div class="card p-4">
                <h4 class="fw-bold mb-4 text-dark"><i class="bi bi-basket-fill text-success me-2"></i>Tóm tắt đơn hàng</h4>
                <ul class="list-group list-group-flush mb-4">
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
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted">Tổng tiền hàng</span>
                        <span class="fw-bold" id="rawTotalText">${grandTotal}đ</span>
                    </div>
                    <div class="d-flex justify-content-between text-success mb-2">
                        <span>Giảm giá</span>
                        <span class="fw-bold" id="discountText">0đ</span>
                    </div>
                    <div class="d-flex justify-content-between fw-bold fs-4 border-top pt-3 mt-2 text-dark">
                        <span>Cần thanh toán</span>
                        <span class="text-danger" id="finalTotalText">${grandTotal}đ</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    var rawTotal = ${grandTotal};

    function applyVoucherClient() {
        var code = document.getElementById("voucherCodeInput").value.trim();
        var msgBox = document.getElementById("voucherMessage");
        var hiddenInput = document.getElementById("hiddenVoucherCode");
        var discountText = document.getElementById("discountText");
        var finalTotalText = document.getElementById("finalTotalText");
        var applyBtn = document.getElementById("applyVoucherBtn");

        if (code === "") {
            msgBox.innerHTML = "<span class='text-danger'>Vui lòng nhập mã giảm giá</span>";
            return;
        }

        applyBtn.disabled = true;
        applyBtn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>';

        fetch('${pageContext.request.contextPath}/api/voucher/check?code=' + encodeURIComponent(code) + '&totalAmount=' + rawTotal)
            .then(response => response.json())
            .then(data => {
                applyBtn.disabled = false;
                applyBtn.innerHTML = 'Áp dụng';

                if (data.valid) {
                    msgBox.innerHTML = "<span class='text-success'><i class='bi bi-check-circle-fill me-1'></i>" + data.message + "</span>";
                    hiddenInput.value = data.code;
                    
                    var discount = 0;
                    if (data.discountType === "FIXED") {
                        discount = Math.min(data.discountValue, rawTotal);
                    } else {
                        discount = Math.min((rawTotal * data.discountValue) / 100.0, rawTotal);
                    }
                    
                    discountText.innerText = "-" + new Intl.NumberFormat('vi-VN').format(discount) + "đ";
                    finalTotalText.innerText = new Intl.NumberFormat('vi-VN').format(rawTotal - discount) + "đ";
                } else {
                    msgBox.innerHTML = "<span class='text-danger'><i class='bi bi-x-circle-fill me-1'></i>" + data.message + "</span>";
                    hiddenInput.value = "";
                    discountText.innerText = "0đ";
                    finalTotalText.innerText = new Intl.NumberFormat('vi-VN').format(rawTotal) + "đ";
                }
            })
            .catch(error => {
                applyBtn.disabled = false;
                applyBtn.innerHTML = 'Áp dụng';
                msgBox.innerHTML = "<span class='text-danger'>Có lỗi xảy ra, vui lòng thử lại</span>";
            });
    }</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
