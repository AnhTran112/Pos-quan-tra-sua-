package com.pos.service;

import com.pos.dao.UserDao;
import com.pos.entity.User;

import java.util.List;

public class UserService {
    private final UserDao userDao = new UserDao();

    public User authenticate(String username, String password) {
        User user = userDao.findByUsername(username);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }

    public List<User> getAllUsers() {
        return userDao.getAllUsers();
    }

    public User getUserById(Long id) {
        return userDao.findById(id);
    }

    public void createUser(String username, String password, String role, String fullName) {
        if (username == null || username.isBlank() || password == null || password.isBlank()) {
            throw new IllegalArgumentException("Tài khoản và mật khẩu không được trống.");
        }
        if (userDao.findByUsername(username) != null) {
            throw new IllegalArgumentException("Tài khoản " + username + " đã tồn tại.");
        }
        User user = new User(username, password, role, fullName);
        userDao.save(user);
    }

    public void updateUser(Long id, String username, String password, String role, String fullName) {
        User user = userDao.findById(id);
        if (user == null) {
            throw new IllegalArgumentException("Không tìm thấy tài khoản.");
        }
        User existing = userDao.findByUsername(username);
        if (existing != null && !existing.getId().equals(id)) {
            throw new IllegalArgumentException("Tài khoản " + username + " đã tồn tại.");
        }
        user.setUsername(username);
        if (password != null && !password.isBlank()) {
            user.setPassword(password);
        }
        user.setRole(role);
        user.setFullName(fullName);
        userDao.update(user);
    }

    public void deleteUser(Long id) {
        userDao.delete(id);
    }

    public void ensureDefaultUsers() {
        if (userDao.findByUsername("admin") == null) {
            createUser("admin", "admin123", "ADMIN", "Quản trị viên");
        }
        if (userDao.findByUsername("staff") == null) {
            createUser("staff", "staff123", "STAFF", "Nhân viên bán hàng");
        }
    }
}
