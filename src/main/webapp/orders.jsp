<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Lịch sử đơn hàng & Báo cáo - Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/admin_style.css">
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
                <a href="${pageContext.request.contextPath}/admin/dashboard" class="px-4"><i class="bi bi-pie-chart-fill me-2"></i> Tổng quan</a>
                <a href="${pageContext.request.contextPath}/admin/products" class="px-4"><i class="bi bi-box-seam me-2"></i> Sản phẩm</a>
                <a href="${pageContext.request.contextPath}/admin/customers" class="px-4"><i class="bi bi-people me-2"></i> Khách hàng</a>
                <a href="${pageContext.request.contextPath}/admin/employees" class="px-4"><i class="bi bi-person-badge me-2"></i> Nhân viên</a>
                <a href="${pageContext.request.contextPath}/admin/vouchers" class="px-4"><i class="bi bi-ticket-perforated me-2"></i> Khuyến mãi</a>
                <a href="${pageContext.request.contextPath}/orders" class="px-4 active"><i class="bi bi-receipt me-2"></i> Đơn hàng & Báo cáo</a>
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
                    <h2 class="fw-bold text-dark">Quản lý Đơn hàng</h2>
                    <p class="text-muted mb-0">Theo dõi, duyệt và in biên lai đơn hàng.</p>
                </div>
                <div class="d-flex gap-2">
                    <a href="${pageContext.request.contextPath}/admin/export?type=excel" class="btn btn-success"><i class="bi bi-file-earmark-excel me-1"></i> Xuất Excel</a>
                    <a href="${pageContext.request.contextPath}/admin/export?type=pdf" target="_blank" class="btn btn-danger"><i class="bi bi-file-earmark-pdf me-1"></i> Xuất PDF (A4)</a>
                </div>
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

            <!-- Orders List -->
            <div class="card p-4">
                <h4 class="fw-bold mb-3 text-dark">Lịch sử đơn hàng chi tiết</h4>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                        <tr>
                            <th>Mã đơn</th>
                            <th>Thời gian</th>
                            <th>Khách hàng</th>
                            <th>Khuyến mãi</th>
                            <th>Thanh toán</th>
                            <th>Thành tiền</th>
                            <th>Chi tiết món</th>
                            <th>Trạng thái</th>
                            <th>In ấn</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr>
                                <td><strong>${order.orderCode}</strong></td>
                                <td><small class="text-muted">${order.createdAt}</small></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty order.customerPhone}">
                                            <strong>${order.customerName}</strong><br/>
                                            <small class="text-muted">${order.customerPhone}</small>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">Khách tại quầy</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${order.discountAmount > 0}">
                                            <span class="badge bg-success-subtle text-success border border-success">
                                                -${order.discountAmount}đ (${order.voucherCode})
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">-</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td><span class="badge bg-light text-dark border">${order.paymentMethod}</span></td>
                                <td><strong class="text-danger">${order.totalAmount}đ</strong></td>
                                <td>
                                    <c:forEach var="item" items="${order.items}">
                                        <div class="small text-dark">${item.quantity} x ${item.product.name} (${item.size}) (${item.unitPrice}đ)</div>
                                    </c:forEach>
                                </td>
                                <td>
                                    <form method="post" action="${pageContext.request.contextPath}/orders" class="d-flex gap-2 align-items-center">
                                        <input type="hidden" name="action" value="updateStatus" />
                                        <input type="hidden" name="orderId" value="${order.id}" />
                                        <select name="status" class="form-select form-select-sm w-auto">
                                            <option value="PAID" ${order.status == 'PAID' ? 'selected' : ''}>Đã thanh toán</option>
                                            <option value="PREPARING" ${order.status == 'PREPARING' ? 'selected' : ''}>Đang chuẩn bị</option>
                                            <option value="READY" ${order.status == 'READY' ? 'selected' : ''}>Sẵn sàng lấy</option>
                                            <option value="COMPLETED" ${order.status == 'COMPLETED' ? 'selected' : ''}>Hoàn tất</option>
                                        </select>
                                        <button class="btn btn-sm btn-outline-primary p-1 px-2"><i class="bi bi-check2"></i></button>
                                    </form>
                                </td>
                                <td>
                                    <button onclick="printReceipt(${order.id})" class="btn btn-outline-secondary btn-sm"><i class="bi bi-printer"></i> In</button>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function printReceipt(orderId) {
        var printUrl = '${pageContext.request.contextPath}/orders/print?id=' + orderId;
        var printWindow = window.open(printUrl, 'In hóa đơn', 'width=350,height=600');
    }
</script>
</body>
</html>


