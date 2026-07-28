<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Tổng Quan - TEA POS ADMIN</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/admin_style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .stat-card {
            border: none;
            border-radius: 20px;
            padding: 24px;
            color: white;
            position: relative;
            overflow: hidden;
            box-shadow: 0 10px 20px rgba(0,0,0,0.05);
        }
        .stat-card.bg-pink { background: linear-gradient(135deg, #ff477e, #ff8fa3); }
        .stat-card.bg-purple { background: linear-gradient(135deg, #a855f7, #c084fc); }
        .stat-card.bg-orange { background: linear-gradient(135deg, #f97316, #fb923c); }
        .stat-card.bg-blue { background: linear-gradient(135deg, #3b82f6, #60a5fa); }
        .stat-icon {
            position: absolute;
            right: -10px;
            bottom: -20px;
            font-size: 6rem;
            opacity: 0.2;
            transform: rotate(-15deg);
        }
        .chart-container {
            background: white;
            border-radius: 20px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.03);
            height: 350px;
            position: relative;
        }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <!-- Sidebar Navigation -->
        <div class="col-md-3 col-lg-2 px-0 sidebar d-flex flex-column">
            <div class="p-3 text-center border-bottom border-secondary">
                <h4 class="sidebar-brand text-center mb-0">TEA POS ADMIN</h4>
            </div>
            <div class="flex-grow-1 py-3">
                <a href="${pageContext.request.contextPath}/admin/dashboard" class="px-4 active"><i class="bi bi-pie-chart-fill me-2"></i> Tổng quan</a>
                <a href="${pageContext.request.contextPath}/admin/products" class="px-4"><i class="bi bi-box-seam me-2"></i> Sản phẩm</a>
                <a href="${pageContext.request.contextPath}/admin/customers" class="px-4"><i class="bi bi-people me-2"></i> Khách hàng</a>
                <a href="${pageContext.request.contextPath}/admin/employees" class="px-4"><i class="bi bi-person-badge me-2"></i> Nhân viên</a>
                <a href="${pageContext.request.contextPath}/admin/vouchers" class="px-4"><i class="bi bi-ticket-perforated me-2"></i> Khuyến mãi</a>
                <a href="${pageContext.request.contextPath}/orders" class="px-4"><i class="bi bi-receipt me-2"></i> Đơn hàng & Báo cáo</a>
                <a href="${pageContext.request.contextPath}/admin/contacts" class="px-4"><i class="bi bi-chat-left-text me-2"></i> Phản hồi</a>
                <a href="${pageContext.request.contextPath}/admin/config" class="px-4"><i class="bi bi-gear me-2"></i> Cấu hình</a>
            </div>
            <div class="p-3 border-top border-secondary">
                <div class="d-flex align-items-center mb-2 justify-content-center">
                    <small class="text-white">Chào, ${sessionScope.currentUser.fullName}</small>
                </div>
                <a href="${pageContext.request.contextPath}/pos" class="btn btn-primary btn-sm text-white w-100 mb-2"><i class="bi bi-laptop me-1"></i> Giao diện POS</a>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm text-white w-100"><i class="bi bi-box-arrow-right me-1"></i> Đăng xuất</a>
            </div>
        </div>

        <!-- Main Content -->
        <div class="col-md-9 col-lg-10 p-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="fw-bold text-dark">Tổng Quan (Analytics)</h2>
                    <p class="text-muted mb-0">Thống kê hoạt động kinh doanh của quán.</p>
                </div>
            </div>

            <!-- Stats Row -->
            <div class="row g-4 mb-4">
                <div class="col-md-3">
                    <div class="stat-card bg-pink">
                        <i class="bi bi-cash-stack stat-icon"></i>
                        <h6 class="fw-semibold opacity-75">TỔNG DOANH THU</h6>
                        <h3 class="fw-bold mb-0"><fmt:formatNumber value="${totalRevenue}" pattern="#,###"/> đ</h3>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card bg-purple">
                        <i class="bi bi-bag-check-fill stat-icon"></i>
                        <h6 class="fw-semibold opacity-75">TỔNG ĐƠN HÀNG</h6>
                        <h3 class="fw-bold mb-0">${totalOrders}</h3>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card bg-orange">
                        <i class="bi bi-people-fill stat-icon"></i>
                        <h6 class="fw-semibold opacity-75">SỐ KHÁCH HÀNG</h6>
                        <h3 class="fw-bold mb-0">${totalCustomers}</h3>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card bg-blue">
                        <i class="bi bi-cup-straw stat-icon"></i>
                        <h6 class="fw-semibold opacity-75">MẶT HÀNG ĐANG BÁN</h6>
                        <h3 class="fw-bold mb-0">${totalProducts}</h3>
                    </div>
                </div>
            </div>

            <!-- Charts Row -->
            <div class="row g-4">
                <div class="col-md-8">
                    <div class="chart-container">
                        <h5 class="fw-bold text-dark mb-3">Biểu Đồ Doanh Thu (7 Ngày Gần Nhất)</h5>
                        <canvas id="revenueChart"></canvas>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="chart-container">
                        <h5 class="fw-bold text-dark mb-3">Trạng Thái Đơn Hàng</h5>
                        <canvas id="statusChart"></canvas>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

<script>
    const revenueDataRaw = ${revenueDataJson};
    const statusDataRaw = ${statusDataJson};

    // Process Revenue Data
    const revLabels = revenueDataRaw.map(r => r[0]).reverse();
    const revValues = revenueDataRaw.map(r => r[1]).reverse();

    const ctxRev = document.getElementById('revenueChart').getContext('2d');
    new Chart(ctxRev, {
        type: 'line',
        data: {
            labels: revLabels,
            datasets: [{
                label: 'Doanh thu (VNĐ)',
                data: revValues,
                borderColor: '#ff477e',
                backgroundColor: 'rgba(255, 71, 126, 0.2)',
                borderWidth: 3,
                tension: 0.4,
                fill: true,
                pointBackgroundColor: '#fff',
                pointBorderColor: '#ff477e',
                pointBorderWidth: 2,
                pointRadius: 5
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { display: false }
            },
            scales: {
                y: { beginAtZero: true, grid: { borderDash: [5, 5] } },
                x: { grid: { display: false } }
            }
        }
    });

    // Process Status Data
    const statusLabels = statusDataRaw.map(s => s[0]);
    const statusValues = statusDataRaw.map(s => s[1]);
    const statusColors = statusLabels.map(label => {
        if (label === 'COMPLETED') return '#10b981';
        if (label === 'PENDING') return '#f59e0b';
        if (label === 'PAID') return '#3b82f6';
        if (label === 'CANCELLED') return '#ef4444';
        return '#8b5cf6';
    });

    const ctxStatus = document.getElementById('statusChart').getContext('2d');
    new Chart(ctxStatus, {
        type: 'doughnut',
        data: {
            labels: statusLabels,
            datasets: [{
                data: statusValues,
                backgroundColor: statusColors,
                borderWidth: 0,
                hoverOffset: 10
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            cutout: '70%',
            plugins: {
                legend: { position: 'bottom' }
            }
        }
    });
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
