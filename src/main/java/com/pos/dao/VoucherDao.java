package com.pos.dao;

import com.pos.entity.Voucher;
import com.pos.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.List;

public class VoucherDao {
    public List<Voucher> getAllVouchers() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from Voucher order by expiryDate desc", Voucher.class).list();
        }
    }

    public Voucher findById(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Voucher.class, id);
        }
    }

    public Voucher findByCode(String code) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Voucher> query = session.createQuery("from Voucher where code = :code", Voucher.class);
            query.setParameter("code", code.trim().toUpperCase());
            return query.uniqueResult();
        }
    }

    public Voucher findByCode(Session session, String code) {
        Query<Voucher> query = session.createQuery("from Voucher where code = :code", Voucher.class);
        query.setParameter("code", code.trim().toUpperCase());
        return query.uniqueResult();
    }

    public void save(Voucher voucher) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.persist(voucher);
            tx.commit();
        } catch (RuntimeException ex) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw ex;
        }
    }

    public void update(Voucher voucher) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.merge(voucher);
            tx.commit();
        } catch (RuntimeException ex) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw ex;
        }
    }

    public void delete(Long id) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            Voucher voucher = session.get(Voucher.class, id);
            if (voucher != null) {
                session.remove(voucher);
            }
            tx.commit();
        } catch (RuntimeException ex) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw ex;
        }
    }
}
