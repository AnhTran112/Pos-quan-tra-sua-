<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Hóa đơn thanh toán - ${order.orderCode}</title>
    <style>
        body {
            font-family: 'Courier New', Courier, monospace, 'Outfit', sans-serif;
            font-size: 13px;
            color: #000;
            margin: 0;
            padding: 15px;
            background: #fff;
            width: 80mm;
            box-sizing: border-box;
        }

        .text-center { text-align: center; }
        .text-right { text-align: right; }
        .fw-bold { font-weight: bold; }
        .divider { border-top: 1px dashed #000; margin: 10px 0; }
        .brand-name { font-size: 18px; font-weight: bold; text-transform: uppercase; margin-bottom: 2px; }
        .info-table, .items-table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        .items-table th { border-bottom: 1px solid #000; text-align: left; padding: 4px 0; }
        .items-table td { padding: 4px 0; vertical-align: top; }
        
        @media print {
            .no-print { display: none; }
            body { padding: 0; margin: 0; }
        }
    </style>
</head>
<body>
    <div class="no-print" style="margin-bottom: 15px;">
        <button onclick="window.print()" style="padding: 6px 12px; cursor: pointer;">In Hóa Đơn</button>
        <button onclick="window.close()" style="padding: 6px 12px; cursor: pointer; margin-left: 10px;">Đóng cửa sổ</button>
    </div>

    <!-- Header -->
    <div class="text-center">
        <div class="brand-name">${applicationScope.appConfig.storeName != null ? applicationScope.appConfig.storeName : 'TEA POS STORE'}</div>
        <div>Địa chỉ: ${applicationScope.appConfig.address != null ? applicationScope.appConfig.address : 'Số 1 Đại Cồ Việt, Hai Bà Trưng, HN'}</div>
        <div>Điện thoại: ${applicationScope.appConfig.phone != null ? applicationScope.appConfig.phone : '1900 1234'}</div>
    </div>
    
    <div class="divider"></div>
    
    <!-- Info -->
    <table class="info-table">
        <tr>
            <td class="fw-bold">Mã đơn:</td>
            <td>${order.orderCode}</td>
        </tr>
        <tr>
            <td>Ngày tạo:</td>
            <td>${order.createdAt}</td>
        </tr>
        <c:if test="${not empty order.user}">
            <tr>
                <td>Thu ngân:</td>
                <td>${order.user.fullName}</td>
            </tr>
        </c:if>
        <c:if test="${not empty order.customerPhone}">
            <tr>
                <td>Khách hàng:</td>
                <td>${order.customerName} (${order.customerPhone})</td>
            </tr>
        </c:if>
    </table>

    <div class="divider"></div>

    <!-- Items -->
    <table class="items-table">
        <thead>
            <tr>
                <th>Tên món</th>
                <th class="text-center">SL</th>
                <th class="text-right">Thành tiền</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="item" items="${order.items}">
                <tr>
                    <td>
                        ${item.product.name} (${item.size})<br/>
                        <small>@${item.unitPrice}đ</small>
                    </td>
                    <td class="text-center">${item.quantity}</td>
                    <td class="text-right">${item.lineTotal}đ</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <div class="divider"></div>

    <!-- Totals -->
    <table class="info-table">
        <c:if test="${order.discountAmount > 0}">
            <tr>
                <td>Khuyến mãi (${order.voucherCode}):</td>
                <td class="text-right fw-bold">-${order.discountAmount}đ</td>
            </tr>
        </c:if>
        <tr>
            <td class="fw-bold">Tổng thanh toán:</td>
            <td class="text-right fw-bold" style="font-size: 15px;">${order.totalAmount}đ</td>
        </tr>
        <tr>
            <td>Thanh toán:</td>
            <td class="text-right">${order.paymentMethod}</td>
        </tr>
        <tr>
            <td>Trạng thái:</td>
            <td class="text-right fw-bold">${order.status == 'PAID' ? 'ĐÃ THANH TOÁN' : 'CHƯA THANH TOÁN'}</td>
        </tr>
    </table>

    <div class="divider"></div>
    
    <div class="text-center fw-bold" style="margin-top: 15px;">
        Cảm ơn Quý khách!<br/>
        Hẹn gặp lại quý khách lần sau!
    </div>

    <!-- Auto Print Script -->
    <script>
        window.addEventListener('load', function() {
            window.print();
        });
    </script>
</body>
</html>
