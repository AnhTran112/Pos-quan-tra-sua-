package com.pos.service;

import com.pos.dao.OrderDao;
import com.pos.dao.ProductDao;
import com.pos.dao.CustomerDao;
import com.pos.dao.VoucherDao;
import com.pos.entity.OrderEntity;
import com.pos.entity.OrderItem;
import com.pos.entity.Product;
import com.pos.entity.Customer;
import com.pos.entity.Voucher;
import com.pos.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

public class OrderService {
    private final ProductDao productDao = new ProductDao();
    private final OrderDao orderDao = new OrderDao();
    private final CustomerDao customerDao = new CustomerDao();
    private final VoucherDao voucherDao = new VoucherDao();

    public OrderEntity createOrder(OrderEntity order) {
        if (order == null || order.getItems() == null || order.getItems().isEmpty()) {
            throw new IllegalArgumentException("Đơn hàng phải có ít nhất 1 món");
        }

        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();

            double subtotal = 0.0;
            for (OrderItem item : order.getItems()) {
                Product product = productDao.findById(session, item.getProduct().getId());
                if (product == null) {
                    throw new IllegalArgumentException("Sản phẩm không tồn tại");
                }
                if (product.getStockQuantity() < item.getQuantity()) {
                    throw new IllegalArgumentException("Sản phẩm " + product.getName() + " không đủ tồn kho");
                }
                item.setProduct(product);
                item.setOrderEntity(order);

                double calculatedPrice = product.getPrice();
                String itemSize = item.getSize() != null ? item.getSize() : "M";
                if ("L".equals(itemSize)) {
                    calculatedPrice += 5000;
                } else if ("XL".equals(itemSize)) {
                    calculatedPrice += 10000;
                }
                item.setUnitPrice(calculatedPrice);
                subtotal += item.getLineTotal();

                product.setStockQuantity(product.getStockQuantity() - item.getQuantity());
                productDao.update(session, product);
            }

            // Process Voucher discount if present
            double discount = 0.0;
            if (order.getVoucherCode() != null && !order.getVoucherCode().isBlank()) {
                Voucher voucher = voucherDao.findByCode(session, order.getVoucherCode().trim().toUpperCase());
                if (voucher != null && voucher.isActive()) {
                    boolean isValid = true;
                    if (voucher.getExpiryDate() != null && voucher.getExpiryDate().isBefore(LocalDateTime.now())) {
                        isValid = false;
                    }
                    if (subtotal < voucher.getMinOrderAmount()) {
                        isValid = false;
                    }
                    if (isValid) {
                        if ("FIXED".equals(voucher.getDiscountType())) {
                            discount = Math.min(voucher.getDiscountValue(), subtotal);
                        } else if ("PERCENTAGE".equals(voucher.getDiscountType())) {
                            discount = Math.min((subtotal * voucher.getDiscountValue()) / 100.0, subtotal);
                        }
                        order.setDiscountAmount(discount);
                    } else {
                        order.setVoucherCode(null);
                        order.setDiscountAmount(0.0);
                    }
                } else {
                    order.setVoucherCode(null);
                    order.setDiscountAmount(0.0);
                }
            }

            // Link Customer by phone
            if (order.getCustomerPhone() != null && !order.getCustomerPhone().isBlank()) {
                String phone = order.getCustomerPhone().trim();
                Customer customer = customerDao.findByPhone(session, phone);
                if (customer == null) {
                    String name = (order.getCustomerName() != null && !order.getCustomerName().isBlank()) 
                            ? order.getCustomerName().trim() : "Khách hàng " + phone;
                    customer = new Customer(name, phone, "", "");
                    customerDao.save(session, customer);
                }
                order.setCustomer(customer);
                order.setCustomerName(customer.getFullName());
                order.setCustomerPhone(customer.getPhone());
            }

            order.setTotalAmount(Math.max(0.0, subtotal - discount));
            if (order.getStatus() == null || order.getStatus().isBlank()) {
                order.setStatus("PAID");
            }
            order.setCreatedAt(LocalDateTime.now());
            if (order.getOrderCode() == null || order.getOrderCode().isBlank()) {
                order.setOrderCode("ORD-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
            }

            OrderEntity savedOrder = orderDao.save(session, order);
            tx.commit();
            return savedOrder;
        } catch (RuntimeException ex) {
            if (tx != null && tx.isActive()) {
                try {
                    tx.rollback();
                } catch (Exception rbe) {
                    System.err.println("Rollback failed: " + rbe.getMessage());
                }
            }
            throw ex;
        }
    }

    public List<OrderItem> getLineItems(OrderEntity order) {
        return order.getItems();
    }

    public OrderEntity getOrderById(Long id) {
        return orderDao.getOrderById(id);
    }

    public OrderEntity getOrderByCode(String code) {
        return orderDao.getOrderByCode(code);
    }

    public List<OrderEntity> getAllOrders() {
        return orderDao.getAllOrders();
    }

    public List<OrderEntity> getOrdersByCustomerId(Long customerId) {
        return orderDao.getOrdersByCustomerId(customerId);
    }

    public void updateStatus(Long orderId, String status) {
        if (orderId == null) {
            throw new IllegalArgumentException("Thiếu mã đơn hàng");
        }
        if (status == null || status.isBlank()) {
            throw new IllegalArgumentException("Vui lòng chọn trạng thái");
        }

        OrderEntity order = orderDao.getOrderById(orderId);
        if (order == null) {
            throw new IllegalArgumentException("Không tìm thấy đơn hàng");
        }

        order.setStatus(status.trim().toUpperCase());
        orderDao.update(order);
    }

    public void updateStatusByCode(String orderCode, String status) {
        if (orderCode == null || orderCode.isBlank()) {
            throw new IllegalArgumentException("Thiếu mã đơn hàng");
        }
        OrderEntity order = orderDao.findByOrderCode(orderCode);
        if (order != null) {
            order.setStatus(status.trim().toUpperCase());
            orderDao.update(order);
        }
    }

    public double getTotalRevenue() {
        return orderDao.getTotalRevenue();
    }

    public long getTotalOrders() {
        return orderDao.getTotalOrders();
    }

    public List<Object[]> getOrderStatusCounts() {
        return orderDao.getOrderStatusCounts();
    }

    public List<Object[]> getRevenueByDate(int days) {
        return orderDao.getRevenueByDate(days);
    }

    public DashboardSummary getDashboardSummary() {
        List<OrderEntity> orders = orderDao.getAllOrders();
        LocalDate today = LocalDate.now();

        DashboardSummary summary = new DashboardSummary();
        summary.setTotalOrders(orders.size());

        double totalRevenue = 0.0;
        double todayRevenue = 0.0;
        int todayOrders = 0;
        Map<String, Integer> itemCount = new HashMap<>();

        for (OrderEntity order : orders) {
            totalRevenue += order.getTotalAmount();
            if (order.getCreatedAt() != null && order.getCreatedAt().toLocalDate().equals(today)) {
                todayRevenue += order.getTotalAmount();
                todayOrders++;
            }

            if (order.getItems() != null) {
                for (OrderItem item : order.getItems()) {
                    if (item.getProduct() != null) {
                        itemCount.put(item.getProduct().getName(), itemCount.getOrDefault(item.getProduct().getName(), 0) + item.getQuantity());
                    }
                }
            }
        }

        summary.setTotalRevenue(totalRevenue);
        summary.setTodayOrders(todayOrders);
        summary.setTodayRevenue(todayRevenue);

        itemCount.entrySet().stream()
                .sorted((a, b) -> b.getValue().compareTo(a.getValue()))
                .limit(5)
                .forEach(entry -> summary.getTopItems().add(entry.getKey() + " (" + entry.getValue() + " ly)"));

        return summary;
    }
}
