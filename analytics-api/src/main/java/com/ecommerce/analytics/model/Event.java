package com.ecommerce.analytics.model;

import java.io.Serializable;

public class Event implements Serializable {
    private String eventId;
    private String userId;
    private String eventType; // VIEW_PRODUCT, ADD_TO_CART, PURCHASE
    private String productId;
    private Double price;
    private Integer quantity;
    private Long timestamp;
    private String category;

    public Event() {
    }

    public Event(String eventId, String userId, String eventType, String productId, Double price, Integer quantity,
            Long timestamp) {
        this.eventId = eventId;
        this.userId = userId;
        this.eventType = eventType;
        this.productId = productId;
        this.price = price;
        this.quantity = quantity;
        this.timestamp = timestamp;
    }

    public String getEventId() {
        return eventId;
    }

    public void setEventId(String eventId) {
        this.eventId = eventId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getEventType() {
        return eventType;
    }

    public void setEventType(String eventType) {
        this.eventType = eventType;
    }

    public String getProductId() {
        return productId;
    }

    public void setProductId(String productId) {
        this.productId = productId;
    }

    public Double getPrice() {
        return price;
    }

    public void setPrice(Double price) {
        this.price = price;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public Long getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(Long timestamp) {
        this.timestamp = timestamp;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }
}
