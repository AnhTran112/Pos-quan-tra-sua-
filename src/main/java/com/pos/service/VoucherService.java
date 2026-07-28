package com.pos.service;

import com.pos.dao.VoucherDao;
import com.pos.entity.Voucher;

import java.time.LocalDateTime;
import java.util.List;

public class VoucherService {
    private final VoucherDao voucherDao = new VoucherDao();

    public List<Voucher> getAllVouchers() {
        return voucherDao.getAllVouchers();
    }

    public Voucher getVoucherById(Long id) {
        return voucherDao.findById(id);
    }

    public Voucher getVoucherByCode(String code) {
        if (code == null || code.isBlank()) return null;
        return voucherDao.findByCode(code.trim().toUpperCase());
    }

    public void createVoucher(String code, String discountType, double discountValue, double minOrderAmount, LocalDateTime expiryDate) {
        if (code == null || code.isBlank()) {
            throw new IllegalArgumentException("Mã voucher không được để trống");
        }
        if (voucherDao.findByCode(code) != null) {
            throw new IllegalArgumentException("Mã voucher " + code + " đã tồn tại.");
        }
        Voucher voucher = new Voucher(code.trim().toUpperCase(), discountType, discountValue, minOrderAmount, expiryDate);
        voucherDao.save(voucher);
    }

    public void updateVoucher(Long id, String code, String discountType, double discountValue, double minOrderAmount, LocalDateTime expiryDate, boolean active) {
        Voucher voucher = voucherDao.findById(id);
        if (voucher == null) {
            throw new IllegalArgumentException("Không tìm thấy voucher.");
        }
        Voucher existing = voucherDao.findByCode(code);
        if (existing != null && !existing.getId().equals(id)) {
            throw new IllegalArgumentException("Mã voucher " + code + " đã tồn tại.");
        }
        voucher.setCode(code.trim().toUpperCase());
        voucher.setDiscountType(discountType);
        voucher.setDiscountValue(discountValue);
        voucher.setMinOrderAmount(minOrderAmount);
        voucher.setExpiryDate(expiryDate);
        voucher.setActive(active);
        voucherDao.update(voucher);
    }

    public void deleteVoucher(Long id) {
        voucherDao.delete(id);
    }

    public Voucher validateVoucher(String code, double orderTotal) {
        if (code == null || code.isBlank()) {
            throw new IllegalArgumentException("Mã giảm giá trống.");
        }
        Voucher voucher = voucherDao.findByCode(code.trim().toUpperCase());
        if (voucher == null) {
            throw new IllegalArgumentException("Mã giảm giá không tồn tại.");
        }
        if (!voucher.isActive()) {
            throw new IllegalArgumentException("Mã giảm giá đã bị khóa.");
        }
        if (voucher.getExpiryDate() != null && voucher.getExpiryDate().isBefore(LocalDateTime.now())) {
            throw new IllegalArgumentException("Mã giảm giá đã hết hạn sử dụng.");
        }
        if (orderTotal < voucher.getMinOrderAmount()) {
            throw new IllegalArgumentException("Đơn hàng chưa đạt giá trị tối thiểu " + voucher.getMinOrderAmount() + "đ để sử dụng mã này.");
        }
        return voucher;
    }

    public double calculateDiscount(Voucher voucher, double orderTotal) {
        if (voucher == null) return 0.0;
        if ("FIXED".equals(voucher.getDiscountType())) {
            return Math.min(voucher.getDiscountValue(), orderTotal);
        } else if ("PERCENTAGE".equals(voucher.getDiscountType())) {
            double discount = (orderTotal * voucher.getDiscountValue()) / 100.0;
            return Math.min(discount, orderTotal);
        }
        return 0.0;
    }
}
