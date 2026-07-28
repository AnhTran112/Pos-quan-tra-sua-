<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý nhân viên - Admin</title>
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
                <a href="${pageContext.request.contextPath}/admin/employees" class="px-4 active"><i class="bi bi-person-badge me-2"></i> Nhân viên</a>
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
                    <h2 class="fw-bold text-dark">Quản lý nhân viên</h2>
                    <p class="text-muted mb-0">Xem danh sách, thêm, sửa đổi phân quyền nhân viên.</p>
                </div>
                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addEmployeeModal"><i class="bi bi-plus-circle me-1"></i> Thêm nhân viên</button>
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
                            <th>ID</th>
                            <th>Họ và tên</th>
                            <th>Tài khoản</th>
                            <th>Vai trò</th>
                            <th>Hành động</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="emp" items="${employees}">
                            <tr>
                                <td>${emp.id}</td>
                                <td><strong>${emp.fullName}</strong></td>
                                <td><code>${emp.username}</code></td>
                                <td>
                                    <span class="badge ${emp.role == 'ADMIN' ? 'bg-danger' : 'bg-info'}">
                                        ${emp.role == 'ADMIN' ? 'Quản trị viên (ADMIN)' : 'Nhân viên (STAFF)'}
                                    </span>
                                </td>
                                <td>
                                    <button class="btn btn-outline-primary btn-sm me-2" data-bs-toggle="modal" data-bs-target="#editEmployeeModal${emp.id}"><i class="bi bi-pencil"></i> Sửa</button>
                                    <c:if test="${sessionScope.currentUser.id != emp.id}">
                                        <form action="${pageContext.request.contextPath}/admin/employees" method="post" class="d-inline" onsubmit="return confirm('Bạn có chắc chắn muốn xóa nhân viên này?');">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="${emp.id}">
                                            <button type="submit" class="btn btn-outline-danger btn-sm"><i class="bi bi-trash"></i> Xóa</button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>

                            <!-- Edit Modal for each employee -->
                            <div class="modal fade" id="editEmployeeModal${emp.id}" tabindex="-1" aria-hidden="true">
                                <div class="modal-dialog">
                                    <div class="modal-content">
                                        <form action="${pageContext.request.contextPath}/admin/employees" method="post">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="id" value="${emp.id}">
                                            <div class="modal-header">
                                                <h5 class="modal-title">Cập nhật nhân viên: ${emp.fullName}</h5>
                                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                            </div>
                                            <div class="modal-body">
                                                <div class="mb-3">
                                                    <label class="form-label">Họ và tên</label>
                                                    <input type="text" class="form-control" name="fullName" value="${emp.fullName}" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Tài khoản</label>
                                                    <input type="text" class="form-control" name="username" value="${emp.username}" required readonly>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Mật khẩu mới (Để trống nếu không đổi)</label>
                                                    <input type="password" class="form-control" name="password" placeholder="Mật khẩu mới">
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Vai trò</label>
                                                    <select class="form-select" name="role" required>
                                                        <option value="STAFF" ${emp.role == 'STAFF' ? 'selected' : ''}>Nhân viên (STAFF)</option>
                                                        <option value="ADMIN" ${emp.role == 'ADMIN' ? 'selected' : ''}>Quản trị viên (ADMIN)</option>
                                                    </select>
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
<div class="modal fade" id="addEmployeeModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/admin/employees" method="post">
                <input type="hidden" name="action" value="add">
                <div class="modal-header">
                    <h5 class="modal-title">Thêm nhân viên mới</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Họ và tên</label>
                        <input type="text" class="form-control" name="fullName" placeholder="Nguyễn Văn A" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Tài khoản đăng nhập</label>
                        <input type="text" class="form-control" name="username" placeholder="nv_a" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Mật khẩu</label>
                        <input type="password" class="form-control" name="password" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Vai trò</label>
                        <select class="form-select" name="role" required>
                            <option value="STAFF" selected>Nhân viên (STAFF)</option>
                            <option value="ADMIN">Quản trị viên (ADMIN)</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                    <button type="submit" class="btn btn-success">Thêm mới</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


