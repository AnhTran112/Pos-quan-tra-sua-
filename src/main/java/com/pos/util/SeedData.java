package com.pos.util;

import com.pos.entity.Category;
import com.pos.entity.Product;
import com.pos.entity.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class SeedData {
    public static void ensureSeedData() {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Long count = session.createQuery("select count(c) from Category c", Long.class).uniqueResult();
            Long userCount = session.createQuery("select count(u) from User u", Long.class).uniqueResult();
            
            if ((count != null && count > 0) && (userCount != null && userCount > 0)) {
                return;
            }

            tx = session.beginTransaction();
            
            if (count == null || count == 0) {
                Category milkTea = new Category("Trà sữa", "Các món trà sữa truyền thống");
                Category fruit = new Category("Trái cây", "Các món trà sữa trái cây");
                Category topping = new Category("Topping", "Topping và phụ gia");

                session.persist(milkTea);
                session.persist(fruit);
                session.persist(topping);

                session.persist(new Product("Trà sữa matcha", "Matcha thơm ngậy", 39000, 20, "https://images.unsplash.com/photo-1558857563-b37102e98ceb?w=500", milkTea));
                session.persist(new Product("Trà sữa trân châu", "Dễ uống, ngọt dịu", 35000, 30, "https://images.unsplash.com/photo-1558857563-b37102e98ceb?w=500", milkTea));
                session.persist(new Product("Trà sữa dâu", "Hương dâu tươi", 42000, 25, "https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500", fruit));
                session.persist(new Product("Trà sữa xoài", "Mùi xoài thơm", 45000, 18, "https://images.unsplash.com/photo-1622597467836-f38240662c8b?w=500", fruit));
                session.persist(new Product("Topping trân châu", "Trân châu dẻo", 8000, 100, "https://images.unsplash.com/photo-1551024506-0bccd828d307?w=500", topping));
            }
            
            if (userCount == null || userCount == 0) {
                session.persist(new User("admin", "admin123", "ADMIN", "Quản trị viên"));
                session.persist(new User("staff", "staff123", "STAFF", "Nhân viên bán hàng"));
            }

            tx.commit();
        } catch (RuntimeException ex) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw ex;
        }
    }
}
