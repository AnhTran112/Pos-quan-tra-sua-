<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hướng Dẫn Chuyển Khoản - TEA STORE</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background-color: #fafbfe; min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .card { border: none; border-radius: 24px; box-shadow: 0 10px 30px rgba(0,0,0,0.06); max-width: 600px; width: 100%; }
        .qr-code { border: 2px dashed #ff477e; border-radius: 16px; padding: 10px; background: white; max-width: 250px; margin: 0 auto; }
    </style>
</head>
<body>
<div class="container p-3">
    <div class="card p-4 mx-auto">
        <h3 class="fw-bold text-center text-dark mb-1"><i class="bi bi-bank2 text-primary me-2"></i>Chuyển Khoản Ngân Hàng</h3>
        <p class="text-muted text-center small mb-4">Vui lòng quét mã QR hoặc chuyển khoản chính xác thông tin bên dưới để hoàn tất đơn hàng.</p>

        <div class="row g-4">
            <div class="col-md-6 text-center d-flex flex-column justify-content-center">
                <div class="qr-code mb-2">
                    <img id="qrImage" src="https://img.vietqr.io/image/${applicationScope.appConfig.bankBin}-${applicationScope.appConfig.bankAccount}-compact.png?amount=${amount}&addInfo=${applicationScope.appConfig.bankTransferPrefix}%20${orderCode}&accountName=${applicationScope.appConfig.bankAccountName}" alt="Mã QR Chuyển Khoản" class="img-fluid" />
                </div>
                <div class="d-flex justify-content-center gap-2 mb-2">
                    <button type="button" class="btn btn-sm btn-outline-primary py-0 px-2" onclick="showDynamicQR()">QR Tự Động</button>
                    <button type="button" class="btn btn-sm btn-outline-secondary py-0 px-2" onclick="showStaticQR()">QR Ảnh Gốc</button>
                </div>
                <small class="text-muted"><i class="bi bi-qr-code-scan me-1"></i>Sử dụng App Ngân hàng quét QR</small>
            </div>
            
            <div class="col-md-6 border-start-md d-flex flex-column justify-content-between">
                <div>
                    <h5 class="fw-bold text-dark mb-3">Thông tin tài khoản</h5>
                    <div class="mb-2">
                        <small class="text-muted d-block">Ngân hàng</small>
                        <strong>${applicationScope.appConfig.bankName}</strong>
                    </div>
                    <div class="mb-2">
                        <small class="text-muted d-block">Số tài khoản</small>
                        <strong class="fs-5 text-primary">${applicationScope.appConfig.bankAccount}</strong>
                    </div>
                    <div class="mb-2">
                        <small class="text-muted d-block">Chủ tài khoản</small>
                        <strong>${applicationScope.appConfig.bankAccountName}</strong>
                    </div>
                    <div class="mb-2">
                        <small class="text-muted d-block">Số tiền chuyển</small>
                        <strong class="text-danger fs-5">${amount}đ</strong>
                    </div>
                    <div class="mb-3">
                        <small class="text-muted d-block">Nội dung chuyển khoản</small>
                        <strong class="text-primary fs-5"><code>${applicationScope.appConfig.bankTransferPrefix} ${orderCode}</code></strong>
                    </div>
                </div>

                <form action="${pageContext.request.contextPath}/store/payment" method="post">
                    <input type="hidden" name="action" value="confirmPayment">
                    <input type="hidden" name="orderCode" value="${orderCode}">
                    <button type="submit" class="btn btn-success w-100 py-2 rounded-pill fw-bold"><i class="bi bi-check-circle me-1"></i>Tôi Đã Chuyển Khoản</button>
                </form>
            </div>
        </div>
    </div>
</div>
<script>
    function showDynamicQR() {
        document.getElementById("qrImage").src = "https://img.vietqr.io/image/${applicationScope.appConfig.bankBin}-${applicationScope.appConfig.bankAccount}-compact.png?amount=${amount}&addInfo=${applicationScope.appConfig.bankTransferPrefix}%20${orderCode}&accountName=${applicationScope.appConfig.bankAccountName}";
    }
    function showStaticQR() {
        document.getElementById("qrImage").src = "${pageContext.request.contextPath}/static/images/bank_qr.png";
    }
</script>
</body>
</html>
