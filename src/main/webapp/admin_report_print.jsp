<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Báo Cáo Doanh Thu Hệ Thống - TEA POS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background-color: white; color: black; }
        .print-container { max-width: 210mm; margin: 0 auto; padding: 20px; }
        .table th, .table td { font-size: 13px; }
        @media print {
            .no-print { display: none; }
            body { padding: 0; margin: 0; }
        }
    </style>
</head>
<body>
<div class="no-print text-center my-3">
    <button class="btn btn-primary" onclick="window.print()"><i class="bi bi-printer"></i> In báo cáo PDF</button>
    <button class="btn btn-secondary ms-2" onclick="window.close()">Đóng cửa sổ</button>
</div>

<div class="print-container">
    <div class="text-center mb-4 border-bottom pb-3">
        <h2 class="fw-bold mb-1">BÁO CÁO DOANH THU & ĐƠN HÀNG</h2>
        <h5 class="text-muted fw-normal mb-0">Hệ thống Cửa Hàng Trà Sữa TEA POS</h5>
        <span class="small text-muted">Ngày kết xuất: <%= new java.util.Date() %></span>
    </div>

    <!-- Tóm tắt số liệu -->
    <div class="row g-3 mb-4">
        <div class="col-4">
            <div class="border p-3 rounded text-center">
                <small class="text-muted d-block">Tổng số đơn hàng</small>
                <h4 class="fw-bold mb-0">${dashboardSummary.totalOrders} đơn</h4>
            </div>
        </div>
        <div class="col-4">
            <div class="border p-3 rounded text-center">
                <small class="text-muted d-block">Tổng doanh thu</small>
                <h4 class="fw-bold text-success mb-0">${dashboardSummary.totalRevenue}đ</h4>
            </div>
        </div>
        <div class="col-4">
            <div class="border p-3 rounded text-center">
                <small class="text-muted d-block">Số đơn hôm nay</small>
                <h4 class="fw-bold text-primary mb-0">${dashboardSummary.todayOrders} đơn</h4>
            </div>
        </div>
    </div>

    <!-- Bảng đơn hàng -->
    <h5 class="fw-bold mb-3">Danh sách đơn hàng chi tiết</h5>
    <table class="table table-bordered table-striped align-middle">
        <thead class="table-light">
        <tr>
            <th>Mã đơn</th>
            <th>Ngày tạo</th>
            <th>Khách hàng</th>
            <th>Thanh toán</th>
            <th>Khuyến mãi</th>
            <th>Giảm giá</th>
            <th>Tổng tiền</th>
            <th>Trạng thái</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="order" items="${orders}">
            <tr>
                <td><strong>${order.orderCode}</strong></td>
                <td><small>${order.createdAt}</small></td>
                <td>
                    <c:choose>
                        <c:when test="${not empty order.customerPhone}">
                            ${order.customerName}<br/>
                            <small class="text-muted">${order.customerPhone}</small>
                        </c:when>
                        <c:otherwise>
                            <span class="text-muted">Khách vãng lai</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>${order.paymentMethod}</td>
                <td><code>${order.voucherCode}</code></td>
                <td>${order.discountAmount}đ</td>
                <td><strong>${order.totalAmount}đ</strong></td>
                <td>
                    <span class="badge ${order.status == 'PAID' || order.status == 'COMPLETED' ? 'bg-success' : 'bg-warning'} text-white">
                        ${order.status}
                    </span>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <div class="text-end mt-5">
        <p class="mb-0 small text-muted">Người lập báo cáo</p>
        <p class="fw-bold">${sessionScope.currentUser.fullName}</p>
    </div>
</div>

<script>
    window.addEventListener('load', function() {
        window.print();
    });
</script>
</body>
</html>
