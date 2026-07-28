package com.pos.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "order_items")
public class OrderItem {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "order_id", nullable = false)
    private OrderEntity orderEntity;

    @ManyToOne
    @JoinColumn(name = "product_id", nullable = false)
    private Product product;

    private int quantity;
    @Column(name = "unit_price")
    private double unitPrice;

    @Column(name = "size", length = 5)
    private String size = "M";

    public OrderItem() {}

    public OrderItem(OrderEntity orderEntity, Product product, int quantity, double unitPrice, String size) {
        this.orderEntity = orderEntity;
        this.product = product;
        this.quantity = quantity;
        this.unitPrice = unitPrice;
        this.size = size != null ? size : "M";
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public OrderEntity getOrderEntity() { return orderEntity; }
    public void setOrderEntity(OrderEntity orderEntity) { this.orderEntity = orderEntity; }

    public Product getProduct() { return product; }
    public void setProduct(Product product) { this.product = product; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public double getUnitPrice() { return unitPrice; }
    public void setUnitPrice(double unitPrice) { this.unitPrice = unitPrice; }

    public double getLineTotal() { return unitPrice * quantity; }

    public String getSize() { return size; }
    public void setSize(String size) { this.size = size; }
}
