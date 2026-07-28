package com.pos.dao;

import com.pos.entity.OrderEntity;
import com.pos.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.List;

public class OrderDao {
    public OrderEntity getOrderById(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(OrderEntity.class, id);
        }
    }

    public OrderEntity getOrderByCode(String code) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM OrderEntity o WHERE o.orderCode = :code", OrderEntity.class)
                          .setParameter("code", code)
                          .uniqueResult();
        }
    }

    public OrderEntity save(OrderEntity orderEntity) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.persist(orderEntity);
            tx.commit();
            return orderEntity;
        } catch (RuntimeException ex) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw ex;
        }
    }

    public OrderEntity save(Session session, OrderEntity orderEntity) {
        session.persist(orderEntity);
        return orderEntity;
    }

    public void update(OrderEntity orderEntity) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.merge(orderEntity);
            tx.commit();
        } catch (RuntimeException ex) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw ex;
        }
    }

    public List<OrderEntity> getAllOrders() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<OrderEntity> query = session.createQuery(
                    "select distinct o from OrderEntity o " +
                            "left join fetch o.items i " +
                            "left join fetch i.product p " +
                            "left join fetch p.category c " +
                            "order by o.createdAt desc", OrderEntity.class);
            return query.list();
        }
    }

    public List<OrderEntity> getOrdersByCustomerId(Long customerId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<OrderEntity> query = session.createQuery(
                    "select distinct o from OrderEntity o " +
                            "left join fetch o.items i " +
                            "left join fetch i.product p " +
                            "left join fetch p.category c " +
                            "where o.customer.id = :customerId " +
                            "order by o.createdAt desc", OrderEntity.class);
            query.setParameter("customerId", customerId);
            return query.list();
        }
    }

    public OrderEntity findByOrderCode(String orderCode) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<OrderEntity> query = session.createQuery(
                    "from OrderEntity where orderCode = :orderCode", OrderEntity.class);
            query.setParameter("orderCode", orderCode.trim());
            return query.uniqueResult();
        }
    }

    public double getTotalRevenue() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Double total = session.createQuery("select sum(totalAmount) from OrderEntity where status = 'COMPLETED'", Double.class).uniqueResult();
            return total != null ? total : 0.0;
        }
    }

    public long getTotalOrders() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Long count = session.createQuery("select count(o) from OrderEntity o", Long.class).uniqueResult();
            return count != null ? count : 0L;
        }
    }

    public List<Object[]> getOrderStatusCounts() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("select status, count(o) from OrderEntity o group by status", Object[].class).list();
        }
    }

    public List<Object[]> getRevenueByDate(int limitDays) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "select function('date', createdAt), sum(totalAmount) " +
                "from OrderEntity where status = 'COMPLETED' " +
                "group by function('date', createdAt) order by function('date', createdAt) desc", Object[].class)
                .setMaxResults(limitDays)
                .list();
        }
    }
}
