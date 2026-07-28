package com.pos.dao;

import com.pos.entity.StoreConfig;
import com.pos.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class StoreConfigDao {

    public StoreConfig getConfig() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            StoreConfig config = session.get(StoreConfig.class, 1L);
            if (config == null) {
                // Return default if not exists in DB yet
                return StoreConfig.getDefault();
            }
            return config;
        } catch (Exception e) {
            e.printStackTrace();
            return StoreConfig.getDefault();
        }
    }

    public void saveOrUpdate(StoreConfig config) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            config.setId(1L); // Force ID 1
            session.merge(config); // Use merge to insert or update
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            throw new RuntimeException("Lỗi khi lưu cấu hình cửa hàng.");
        }
    }
}
