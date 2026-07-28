<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý sản phẩm - Admin</title>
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
                <a href="${pageContext.request.contextPath}/admin/products" class="px-4 active"><i class="bi bi-box-seam me-2"></i> Sản phẩm</a>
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
                    <h2 class="fw-bold text-dark">Quản lý sản phẩm & danh mục</h2>
                    <p class="text-muted mb-0">Thêm, sửa, xóa sản phẩm và quản lý các danh mục menu.</p>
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

            <div class="row g-4">
                <!-- Add Product -->
                <div class="col-lg-5">
                    <div class="card shadow-sm p-4 mb-4">
                        <h3 class="h4 mb-3 fw-bold text-dark"><i class="bi bi-plus-circle-fill text-success me-2"></i>Thêm sản phẩm mới</h3>
                        <form action="${pageContext.request.contextPath}/admin/products" method="post" class="row g-3">
                            <input type="hidden" name="action" value="add"/>
                            <div class="col-12">
                                <label class="form-label">Tên sản phẩm</label>
                                <input class="form-control" type="text" name="name" placeholder="Tên món (ví dụ: Hồng trà sữa)" required />
                            </div>
                            <div class="col-12">
                                <label class="form-label">Mô tả sản phẩm</label>
                                <textarea class="form-control" name="description" placeholder="Mô tả chi tiết" rows="2"></textarea>
                            </div>
                            <div class="col-6">
                                <label class="form-label">Đơn giá (VND)</label>
                                <input class="form-control" type="number" name="price" step="1000" min="0" placeholder="35000" required />
                            </div>
                            <div class="col-6">
                                <label class="form-label">Số lượng tồn kho</label>
                                <input class="form-control" type="number" name="stockQuantity" min="0" placeholder="100" required />
                            </div>
                            <div class="col-12">
                                <label class="form-label">URL Hình ảnh</label>
                                <input class="form-control" type="text" name="imageUrl" placeholder="static/images/products/..." />
                            </div>
                            <div class="col-12">
                                <label class="form-label">Danh mục sản phẩm</label>
                                <select class="form-select" name="categoryId" required>
                                    <option value="">-- Chọn danh mục --</option>
                                    <c:forEach var="cat" items="${categories}">
                                        <option value="${cat.id}">${cat.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-12 mt-4">
                                <button class="btn btn-success w-100 py-2" type="submit"><i class="bi bi-save me-1"></i> Lưu sản phẩm</button>
                            </div>
                        </form>
                    </div>

                    <!-- Category Management -->
                    <div class="card shadow-sm p-4">
                        <h3 class="h4 mb-3 fw-bold text-dark"><i class="bi bi-tags-fill text-primary me-2"></i>Quản lý danh mục</h3>
                        <form action="${pageContext.request.contextPath}/admin/products" method="post" class="row g-2 mb-3">
                            <input type="hidden" name="action" value="addCategory" />
                            <div class="col-md-5">
                                <input class="form-control" type="text" name="categoryName" placeholder="Tên danh mục" required />
                            </div>
                            <div class="col-md-5">
                                <input class="form-control" type="text" name="categoryDescription" placeholder="Mô tả danh mục" />
                            </div>
                            <div class="col-md-2">
                                <button class="btn btn-primary w-100" type="submit">Thêm</button>
                            </div>
                        </form>
                        <div class="table-responsive" style="max-height: 250px; overflow-y: auto;">
                            <table class="table table-sm table-hover align-middle mb-0">
                                <thead>
                                <tr>
                                    <th>Tên danh mục</th>
                                    <th>Mô tả</th>
                                    <th></th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="cat" items="${categories}">
                                    <tr>
                                        <td><strong>${cat.name}</strong></td>
                                        <td><small class="text-muted">${cat.description}</small></td>
                                        <td class="text-end">
                                            <form action="${pageContext.request.contextPath}/admin/products" method="post" class="d-inline" onsubmit="return confirm('Bạn có chắc muốn xóa danh mục này? Tất cả sản phẩm thuộc danh mục này cũng sẽ bị ảnh hưởng.');">
                                                <input type="hidden" name="action" value="deleteCategory" />
                                                <input type="hidden" name="id" value="${cat.id}" />
                                                <button class="btn btn-outline-danger btn-sm p-1" type="submit"><i class="bi bi-trash"></i></button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- Products List -->
                <div class="col-lg-7">
                    <div class="card shadow-sm p-4">
                        <h3 class="h4 mb-3 fw-bold text-dark"><i class="bi bi-list-ul text-info me-2"></i>Danh sách món</h3>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0">
                                <thead class="table-light">
                                <tr>
                                    <th>Hình ảnh</th>
                                    <th>Sản phẩm</th>
                                    <th>Danh mục</th>
                                    <th>Giá</th>
                                    <th>Tồn kho</th>
                                    <th>Hành động</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="product" items="${products}">
                                    <tr>
                                        <td>
                                            <c:if test="${not empty product.imageUrl}">
                                                <img src="${pageContext.request.contextPath}/${product.imageUrl}" alt="${product.name}" style="width: 50px; height: 50px; object-fit: cover; border-radius: 8px;">
                                            </c:if>
                                            <c:if test="${empty product.imageUrl}">
                                                <div style="width: 50px; height: 50px; background-color: #eee; border-radius: 8px; display: flex; align-items: center; justify-content: center;"><i class="bi bi-image text-muted"></i></div>
                                            </c:if>
                                        </td>
                                        <td>
                                            <strong>${product.name}</strong><br/>
                                            <small class="text-muted">${product.description}</small>
                                        </td>
                                        <td><span class="badge bg-light text-dark border">${product.category.name}</span></td>
                                        <td><strong class="text-danger">${product.price}đ</strong></td>
                                        <td>
                                            <span class="badge ${product.stockQuantity > 5 ? 'bg-success' : 'bg-warning'}">
                                                ${product.stockQuantity} món
                                            </span>
                                        </td>
                                        <td>
                                            <button class="btn btn-outline-primary btn-sm me-2" type="button" data-bs-toggle="modal" data-bs-target="#editProduct${product.id}"><i class="bi bi-pencil"></i> Sửa</button>
                                            <form action="${pageContext.request.contextPath}/admin/products" method="post" class="d-inline" onsubmit="return confirm('Bạn có chắc muốn xóa sản phẩm này?');">
                                                <input type="hidden" name="action" value="delete"/>
                                                <input type="hidden" name="id" value="${product.id}"/>
                                                <button class="btn btn-outline-danger btn-sm" type="submit"><i class="bi bi-trash"></i> Xóa</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Edit Modals for products -->
            <c:forEach var="product" items="${products}">
                <div class="modal fade" id="editProduct${product.id}" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog">
                        <div class="modal-content">
                            <form action="${pageContext.request.contextPath}/admin/products" method="post">
                                <input type="hidden" name="action" value="update" />
                                <input type="hidden" name="id" value="${product.id}" />
                                <div class="modal-header">
                                    <h5 class="modal-title fw-bold">Chỉnh sửa sản phẩm: ${product.name}</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
                                </div>
                                <div class="modal-body row g-3">
                                    <div class="col-12">
                                        <label class="form-label">Tên sản phẩm</label>
                                        <input class="form-control" type="text" name="name" value="${product.name}" required />
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label">Mô tả</label>
                                        <textarea class="form-control" name="description" rows="3">${product.description}</textarea>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Giá bán</label>
                                        <input class="form-control" type="number" name="price" step="1000" min="0" value="${product.price}" required />
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label">Tồn kho</label>
                                        <input class="form-control" type="number" name="stockQuantity" min="0" value="${product.stockQuantity}" required />
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label">URL Hình ảnh</label>
                                        <input class="form-control" type="text" name="imageUrl" value="${product.imageUrl}" />
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label">Danh mục</label>
                                        <select class="form-select" name="categoryId" required>
                                            <c:forEach var="cat" items="${categories}">
                                                <option value="${cat.id}" ${cat.id == product.category.id ? 'selected' : ''}>${cat.name}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button class="btn btn-secondary" type="button" data-bs-dismiss="modal">Đóng</button>
                                    <button class="btn btn-primary" type="submit">Lưu thay đổi</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


