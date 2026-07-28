<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý voucher - Admin</title>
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
                <a href="${pageContext.request.contextPath}/admin/vouchers" class="px-4 active"><i class="bi bi-ticket-perforated me-2"></i> Khuyến mãi</a>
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
                    <h2 class="fw-bold text-dark">Quản lý mã giảm giá</h2>
                    <p class="text-muted mb-0">Thiết lập và quản lý các mã giảm giá cho khách hàng khi thanh toán.</p>
                </div>
                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addVoucherModal"><i class="bi bi-plus-circle me-1"></i> Tạo voucher</button>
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

            <div class="card p-3">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                        <tr>
                            <th>Mã</th>
                            <th>Loại giảm giá</th>
                            <th>Giá trị giảm</th>
                            <th>Đơn hàng tối thiểu</th>
                            <th>Hạn dùng</th>
                            <th>Trạng thái</th>
                            <th>Hành động</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="v" items="${vouchers}">
                            <tr>
                                <td><span class="badge bg-secondary fs-6"><code>${v.code}</code></span></td>
                                <td>${v.discountType == 'PERCENTAGE' ? 'Giảm theo %' : 'Giảm số tiền cố định'}</td>
                                <td>
                                    <strong>
                                        <c:choose>
                                            <c:when test="${v.discountType == 'PERCENTAGE'}">${v.discountValue}%</c:when>
                                            <c:otherwise>${v.discountValue}đ</c:otherwise>
                                        </c:choose>
                                    </strong>
                                </td>
                                <td>${v.minOrderAmount}đ</td>
                                <td>${v.expiryDate != null ? v.expiryDate : '<span class="text-muted">Vô thời hạn</span>'}</td>
                                <td>
                                    <span class="badge ${v.active ? 'bg-success' : 'bg-danger'}">
                                        ${v.active ? 'Kích hoạt' : 'Tạm khóa'}
                                    </span>
                                </td>
                                <td>
                                    <button class="btn btn-outline-primary btn-sm me-2" data-bs-toggle="modal" data-bs-target="#editVoucherModal${v.id}"><i class="bi bi-pencil"></i> Sửa</button>
                                    <form action="${pageContext.request.contextPath}/admin/vouchers" method="post" class="d-inline" onsubmit="return confirm('Bạn có chắc chắn muốn xóa voucher này?');">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="id" value="${v.id}">
                                        <button type="submit" class="btn btn-outline-danger btn-sm"><i class="bi bi-trash"></i> Xóa</button>
                                    </form>
                                </td>
                            </tr>

                            <!-- Edit Modal for each voucher -->
                            <div class="modal fade" id="editVoucherModal${v.id}" tabindex="-1" aria-hidden="true">
                                <div class="modal-dialog">
                                    <div class="modal-content">
                                        <form action="${pageContext.request.contextPath}/admin/vouchers" method="post">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="id" value="${v.id}">
                                            <div class="modal-header">
                                                <h5 class="modal-title">Cập nhật voucher: ${v.code}</h5>
                                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                            </div>
                                            <div class="modal-body">
                                                <div class="mb-3">
                                                    <label class="form-label">Mã code</label>
                                                    <input type="text" class="form-control text-uppercase" name="code" value="${v.code}" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Loại giảm giá</label>
                                                    <select class="form-select" name="discountType" required>
                                                        <option value="PERCENTAGE" ${v.discountType == 'PERCENTAGE' ? 'selected' : ''}>Giảm theo %</option>
                                                        <option value="FIXED" ${v.discountType == 'FIXED' ? 'selected' : ''}>Giảm số tiền cố định</option>
                                                    </select>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Giá trị giảm</label>
                                                    <input type="number" class="form-control" name="discountValue" value="${v.discountValue}" step="any" min="0" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Giá trị đơn hàng tối thiểu</label>
                                                    <input type="number" class="form-control" name="minOrderAmount" value="${v.minOrderAmount}" min="0" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Hạn sử dụng</label>
                                                    <input type="datetime-local" class="form-control" name="expiryDate" value="${v.expiryDate}">
                                                </div>
                                                <div class="mb-3 form-check form-switch">
                                                    <input class="form-check-input" type="checkbox" name="active" id="activeSwitch${v.id}" ${v.active ? 'checked' : ''}>
                                                    <label class="form-check-label" for="activeSwitch${v.id}">Kích hoạt hoạt động</label>
                                                </div>
                                            </div>
                                            <div class="modal-footer">
                                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                                                <button type="submit" class="btn btn-primary">Lưu thay đổi</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Add Modal -->
<div class="modal fade" id="addVoucherModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/admin/vouchers" method="post">
                <input type="hidden" name="action" value="add">
                <div class="modal-header">
                    <h5 class="modal-title">Tạo voucher mới</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Mã code (Ví dụ: GIAM20K, CHAOMUNG)</label>
                        <input type="text" class="form-control text-uppercase" name="code" placeholder="GIAM30" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Loại giảm giá</label>
                        <select class="form-select" name="discountType" required>
                            <option value="FIXED" selected>Giảm số tiền cố định (VND)</option>
                            <option value="PERCENTAGE">Giảm theo phần trăm (%)</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Giá trị giảm</label>
                        <input type="number" class="form-control" name="discountValue" placeholder="15000 hoặc 10" min="0" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Giá trị đơn hàng tối thiểu</label>
                        <input type="number" class="form-control" name="minOrderAmount" placeholder="30000" min="0" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Hạn sử dụng (Không chọn = Vô hạn)</label>
                        <input type="datetime-local" class="form-control" name="expiryDate">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                    <button type="submit" class="btn btn-success">Tạo mới</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


