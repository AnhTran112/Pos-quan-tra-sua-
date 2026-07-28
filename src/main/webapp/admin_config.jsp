<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Cấu hình cửa hàng - Admin</title>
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
                <a href="${pageContext.request.contextPath}/orders" class="px-4"><i class="bi bi-receipt me-2"></i> Đơn hàng & Báo cáo</a>
                <a href="${pageContext.request.contextPath}/admin/contacts" class="px-4"><i class="bi bi-chat-left-text me-2"></i> Phản hồi</a>
                <a href="${pageContext.request.contextPath}/admin/config" class="px-4 active"><i class="bi bi-gear me-2"></i> Cấu hình</a>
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
            <form action="${pageContext.request.contextPath}/admin/config" method="post">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h2 class="fw-bold text-dark">Cấu hình cửa hàng</h2>
                        <p class="text-muted mb-0">Thông tin in hóa đơn, ngân hàng VietQR & tích hợp</p>
                    </div>
                    <div>
                        <button type="submit" class="btn btn-success px-4 py-2 fw-bold"><i class="bi bi-check-lg me-1"></i> Lưu cấu hình</button>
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
                    <!-- Column Left: Store Info & Social -->
                    <div class="col-lg-6">
                        <!-- Thông tin cửa hàng -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header card-header-custom py-3 d-flex align-items-center">
                                <div class="bg-success text-white rounded p-2 me-3 d-flex align-items-center justify-content-center" style="width: 32px; height: 32px;">
                                    <i class="bi bi-shop"></i>
                                </div>
                                <div>
                                    <h5 class="mb-0 fw-bold">Thông tin cửa hàng</h5>
                                    <small class="text-muted">Hiển thị trên hóa đơn in và website</small>
                                </div>
                            </div>
                            <div class="card-body p-4">
                                <div class="mb-3">
                                    <label class="form-label">Tên cửa hàng *</label>
                                    <input type="text" class="form-control" name="storeName" value="${config.storeName}" required />
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Địa chỉ</label>
                                    <input type="text" class="form-control" name="address" value="${config.address}" />
                                </div>
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label class="form-label">Điện thoại</label>
                                        <input type="text" class="form-control" name="phone" value="${config.phone}" />
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label">Mã số thuế</label>
                                        <input type="text" class="form-control" name="taxCode" value="${config.taxCode}" />
                                    </div>
                                </div>
                                <div>
                                    <label class="form-label">Logo (URL)</label>
                                    <input type="text" class="form-control" name="logoUrl" value="${config.logoUrl}" placeholder="https://..." />
                                </div>
                            </div>
                        </div>

                        <!-- Ngân hàng / VietQR -->
                        <div class="card shadow-sm">
                            <div class="card-header card-header-custom py-3 d-flex align-items-center">
                                <div class="bg-primary text-white rounded p-2 me-3 d-flex align-items-center justify-content-center" style="width: 32px; height: 32px;">
                                    <i class="bi bi-bank"></i>
                                </div>
                                <div>
                                    <h5 class="mb-0 fw-bold">Ngân hàng / VietQR</h5>
                                    <small class="text-muted">Sinh mã QR thanh toán cho khách quét</small>
                                </div>
                            </div>
                            <div class="card-body p-4">
                                <div class="row mb-3">
                                    <div class="col-md-8">
                                        <label class="form-label">Tên ngân hàng</label>
                                        <input type="text" class="form-control" name="bankName" value="${config.bankName}" placeholder="MB Bank, Vietcombank..." />
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label">Mã BIN <i class="bi bi-info-circle text-muted" title="Mã BIN ngân hàng để tạo QR. VD: MB=970422"></i></label>
                                        <input type="text" class="form-control" name="bankBin" value="${config.bankBin}" />
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Số tài khoản</label>
                                    <input type="text" class="form-control" name="bankAccount" value="${config.bankAccount}" />
                                </div>
                                <div class="row mb-3">
                                    <div class="col-md-8">
                                        <label class="form-label">Chủ tài khoản</label>
                                        <input type="text" class="form-control" name="bankAccountName" value="${config.bankAccountName}" />
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label">Mã ký hiệu CK</label>
                                        <input type="text" class="form-control" name="bankTransferPrefix" value="${config.bankTransferPrefix}" placeholder="POS" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Column Right: Social & Placeholder -->
                    <div class="col-lg-6">
                        <!-- Mạng xã hội -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header card-header-custom py-3 d-flex align-items-center">
                                <div class="bg-info text-white rounded p-2 me-3 d-flex align-items-center justify-content-center" style="width: 32px; height: 32px;">
                                    <i class="bi bi-share"></i>
                                </div>
                                <div>
                                    <h5 class="mb-0 fw-bold">Mạng xã hội & Liên kết</h5>
                                    <small class="text-muted">Gắn link để khách hàng dễ dàng theo dõi</small>
                                </div>
                            </div>
                            <div class="card-body p-4">
                                <div class="mb-3">
                                    <label class="form-label"><i class="bi bi-facebook text-primary me-1"></i> Link Facebook</label>
                                    <input type="text" class="form-control" name="facebookUrl" value="${config.facebookUrl}" placeholder="https://facebook.com/..." />
                                </div>
                                <div class="mb-3">
                                    <label class="form-label"><i class="bi bi-instagram text-danger me-1"></i> Link Instagram</label>
                                    <input type="text" class="form-control" name="instagramUrl" value="${config.instagramUrl}" placeholder="https://instagram.com/..." />
                                </div>
                                <div>
                                    <label class="form-label"><i class="bi bi-chat-dots text-primary me-1"></i> Link Zalo</label>
                                    <input type="text" class="form-control" name="zaloUrl" value="${config.zaloUrl}" placeholder="https://zalo.me/..." />
                                </div>
                            </div>
                        </div>

                        <!-- Web2M Dummy (As requested by the picture) -->
                        <div class="card shadow-sm mb-4 opacity-50">
                            <div class="card-header card-header-custom py-3 d-flex align-items-center">
                                <div class="bg-secondary text-white rounded p-2 me-3 d-flex align-items-center justify-content-center" style="width: 32px; height: 32px;">
                                    <i class="bi bi-arrow-repeat"></i>
                                </div>
                                <div>
                                    <h5 class="mb-0 fw-bold">WEB2M - đối soát tự động (Sắp ra mắt)</h5>
                                    <small class="text-muted">Poll lịch sử giao dịch ngân hàng</small>
                                </div>
                            </div>
                            <div class="card-body p-4">
                                <div class="mb-3">
                                    <label class="form-label">URL API WEB2M</label>
                                    <input type="password" class="form-control" placeholder="**** (Chưa hỗ trợ)" disabled />
                                </div>
                            </div>
                        </div>

                        <!-- Telegram Dummy (As requested by the picture) -->
                        <div class="card shadow-sm opacity-50">
                            <div class="card-header card-header-custom py-3 d-flex align-items-center">
                                <div class="bg-secondary text-white rounded p-2 me-3 d-flex align-items-center justify-content-center" style="width: 32px; height: 32px;">
                                    <i class="bi bi-telegram"></i>
                                </div>
                                <div>
                                    <h5 class="mb-0 fw-bold">Telegram Bot - thông báo (Sắp ra mắt)</h5>
                                    <small class="text-muted">Gửi cảnh báo thanh toán, tồn thấp...</small>
                                </div>
                            </div>
                            <div class="card-body p-4">
                                <div>
                                    <label class="form-label">Bot Token</label>
                                    <input type="password" class="form-control" placeholder="**** (Chưa hỗ trợ)" disabled />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
