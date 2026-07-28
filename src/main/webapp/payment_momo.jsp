<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cổng Thanh Toán MoMo (Mô Phỏng) - TEA STORE</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background-color: #f4f5f6; min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .momo-container { background: white; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.06); max-width: 450px; width: 100%; border-top: 8px solid #a2207b; overflow: hidden; }
        .momo-header { background-color: #a2207b; color: white; padding: 20px; text-align: center; }
        .momo-logo { width: 55px; height: 55px; border-radius: 12px; display: block; margin: 0 auto 10px auto; background-color: white; padding: 5px; }
        .qr-section { border: 1px solid #e3e6e8; border-radius: 16px; padding: 20px; background: #fafafa; text-align: center; margin: 20px 0; }
        .qr-placeholder { font-size: 8rem; color: #a2207b; line-height: 1; }
        .btn-confirm { background-color: #a2207b; color: white; font-weight: 600; padding: 12px; border-radius: 12px; border: none; transition: background-color 0.2s; }
        .btn-confirm:hover { background-color: #821562; color: white; }
    </style>
</head>
<body>
<div class="momo-container">
    <div class="momo-header">
        <div class="momo-logo d-flex align-items-center justify-content-center fw-bold fs-4 text-dark" style="color: #a2207b !important; font-family: 'Outfit', sans-serif;">momo</div>
        <h4 class="fw-bold mb-0">CỔNG THANH TOÁN MOMO</h4>
        <span class="small opacity-75">Hệ thống mô phỏng thanh toán trực tuyến</span>
    </div>
    
    <div class="p-4">
        <div class="d-flex justify-content-between mb-3 pb-3 border-bottom">
            <div>
                <span class="text-muted d-block small">Nhà cung cấp</span>
                <strong class="text-dark">TEA STORE TRÀ SỮA</strong>
            </div>
            <div class="text-end">
                <span class="text-muted d-block small">Mã đơn hàng</span>
                <strong><code>${orderCode}</code></strong>
            </div>
        </div>

        <div class="d-flex justify-content-between align-items-center mb-3">
            <span class="text-muted">Số tiền cần thanh toán</span>
            <span class="text-danger fw-bold fs-4">${amount}đ</span>
        </div>

        <!-- Simulated MoMo QR code -->
        <div class="qr-section">
            <div class="mb-2" style="max-width: 250px; margin: 0 auto;">
                <img src="${pageContext.request.contextPath}/static/images/momo_qr.png" alt="Mã QR MoMo" class="img-fluid rounded-4 shadow-sm" />
            </div>
            <p class="small text-muted mt-3 mb-0"><i class="bi bi-person-fill text-primary"></i> Chủ tài khoản: <strong>TRẦN TUẤN ANH</strong></p>
            <p class="small text-muted mt-1 mb-0"><i class="bi-info-circle me-1"></i>Vui lòng quét mã QR MoMo để tiến hành thanh toán.</p>
        </div>

        <form action="${pageContext.request.contextPath}/store/payment" method="post">
            <input type="hidden" name="action" value="confirmPayment">
            <input type="hidden" name="orderCode" value="${orderCode}">
            <button type="submit" class="btn btn-confirm w-100"><i class="bi bi-wallet2 me-2"></i>Xác Nhận Thanh Toán Thành Công</button>
        </form>
        
        <div class="text-center mt-3">
            <a href="${pageContext.request.contextPath}/store" class="text-decoration-none small text-muted">Hủy giao dịch, quay lại cửa hàng</a>
        </div>
    </div>
</div>
</body>
</html>
