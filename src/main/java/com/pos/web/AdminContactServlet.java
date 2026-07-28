package com.pos.web;

import com.pos.dao.ContactDao;
import com.pos.entity.ContactEntity;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/contacts")
public class AdminContactServlet extends HttpServlet {
    private final ContactDao contactDao = new ContactDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<ContactEntity> contacts = contactDao.getAllContacts();
        request.setAttribute("contacts", contacts);
        request.setAttribute("pageTitle", "Quản lý phản hồi");
        request.getRequestDispatcher("/admin_contacts.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if ("resolve".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                ContactEntity contact = contactDao.findById(id);
                if (contact != null) {
                    contact.setStatus("RESOLVED");
                    contactDao.update(contact);
                    request.setAttribute("successMessage", "Đã đánh dấu xử lý phản hồi thành công.");
                } else {
                    request.setAttribute("errorMessage", "Không tìm thấy phản hồi này.");
                }
            } else {
                request.setAttribute("errorMessage", "Hành động không hợp lệ.");
            }
        } catch (Exception ex) {
            request.setAttribute("errorMessage", ex.getMessage());
        }

        doGet(request, response);
    }
}
