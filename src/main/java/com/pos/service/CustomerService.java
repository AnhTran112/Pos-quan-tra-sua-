package com.pos.service;

import com.pos.dao.CustomerDao;
import com.pos.entity.Customer;

import java.util.List;

public class CustomerService {
    private final CustomerDao customerDao = new CustomerDao();

    public List<Customer> getAllCustomers() {
        return customerDao.getAllCustomers();
    }

    public Customer getCustomerById(Long id) {
        return customerDao.findById(id);
    }

    public Customer getCustomerByPhone(String phone) {
        if (phone == null || phone.isBlank()) return null;
        return customerDao.findByPhone(phone.trim());
    }

    public Customer saveOrGetCustomer(String fullName, String phone, String email, String address) {
        if (phone == null || phone.isBlank()) {
            throw new IllegalArgumentException("Số điện thoại là bắt buộc");
        }
        Customer existing = customerDao.findByPhone(phone.trim());
        if (existing != null) {
            if (fullName != null && !fullName.isBlank()) existing.setFullName(fullName);
            if (email != null && !email.isBlank()) existing.setEmail(email);
            if (address != null && !address.isBlank()) existing.setAddress(address);
            customerDao.update(existing);
            return existing;
        }
        Customer customer = new Customer(fullName, phone.trim(), email, address);
        return customerDao.save(customer);
    }

    public void createCustomer(String fullName, String phone, String email, String address) {
        if (phone == null || phone.isBlank()) {
            throw new IllegalArgumentException("Số điện thoại không được để trống");
        }
        if (customerDao.findByPhone(phone.trim()) != null) {
            throw new IllegalArgumentException("Số điện thoại " + phone + " đã được đăng ký.");
        }
        Customer customer = new Customer(fullName, phone.trim(), email, address);
        customerDao.save(customer);
    }

    public void updateCustomer(Long id, String fullName, String phone, String email, String address) {
        Customer customer = customerDao.findById(id);
        if (customer == null) {
            throw new IllegalArgumentException("Không tìm thấy khách hàng.");
        }
        Customer existing = customerDao.findByPhone(phone.trim());
        if (existing != null && !existing.getId().equals(id)) {
            throw new IllegalArgumentException("Số điện thoại " + phone + " đã tồn tại.");
        }
        customer.setFullName(fullName);
        customer.setPhone(phone.trim());
        customer.setEmail(email);
        customer.setAddress(address);
        customerDao.update(customer);
    }

    public void deleteCustomer(Long id) {
        customerDao.delete(id);
    }

    public Customer registerCustomer(String fullName, String phone, String email, String address, String password) {
        if (phone == null || phone.isBlank()) {
            throw new IllegalArgumentException("Số điện thoại không được để trống");
        }
        if (password == null || password.isBlank()) {
            throw new IllegalArgumentException("Mật khẩu không được để trống");
        }
        if (customerDao.findByPhone(phone.trim()) != null) {
            throw new IllegalArgumentException("Số điện thoại " + phone + " đã được đăng ký tài khoản trước đó.");
        }
        Customer customer = new Customer(fullName, phone.trim(), email, address, password);
        return customerDao.save(customer);
    }

    public Customer authenticateCustomer(String phone, String password) {
        if (phone == null || phone.isBlank() || password == null || password.isBlank()) {
            return null;
        }
        Customer customer = customerDao.findByPhone(phone.trim());
        if (customer != null && password.equals(customer.getPassword())) {
            return customer;
        }
        return null;
    }
}
