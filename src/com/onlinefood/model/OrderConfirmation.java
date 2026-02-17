package com.onlinefood.model;

import java.util.Date;

public class OrderConfirmation {
    private int confirmationId;
    private int orderId;
    private Date confirmationDate;
    private String confirmationNumber;
    private String paymentStatus;
    private String transactionId;
    private String deliveryAgentName;
    private String deliveryAgentContact;
    private String restaurantContact;
    
    public OrderConfirmation() {
    }

    public OrderConfirmation(int confirmationId, int orderId, Date confirmationDate, 
                           String confirmationNumber, String paymentStatus, 
                           String transactionId, String deliveryAgentName, 
                           String deliveryAgentContact, String restaurantContact) {
        this.confirmationId = confirmationId;
        this.orderId = orderId;
        this.confirmationDate = confirmationDate;
        this.confirmationNumber = confirmationNumber;
        this.paymentStatus = paymentStatus;
        this.transactionId = transactionId;
        this.deliveryAgentName = deliveryAgentName;
        this.deliveryAgentContact = deliveryAgentContact;
        this.restaurantContact = restaurantContact;
    }

    // Getters and Setters
    public int getConfirmationId() {
        return confirmationId;
    }

    public void setConfirmationId(int confirmationId) {
        this.confirmationId = confirmationId;
    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public Date getConfirmationDate() {
        return confirmationDate;
    }

    public void setConfirmationDate(Date confirmationDate) {
        this.confirmationDate = confirmationDate;
    }

    public String getConfirmationNumber() {
        return confirmationNumber;
    }

    public void setConfirmationNumber(String confirmationNumber) {
        this.confirmationNumber = confirmationNumber;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }

    public void setPaymentStatus(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public String getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(String transactionId) {
        this.transactionId = transactionId;
    }

    public String getDeliveryAgentName() {
        return deliveryAgentName;
    }

    public void setDeliveryAgentName(String deliveryAgentName) {
        this.deliveryAgentName = deliveryAgentName;
    }

    public String getDeliveryAgentContact() {
        return deliveryAgentContact;
    }

    public void setDeliveryAgentContact(String deliveryAgentContact) {
        this.deliveryAgentContact = deliveryAgentContact;
    }

    public String getRestaurantContact() {
        return restaurantContact;
    }

    public void setRestaurantContact(String restaurantContact) {
        this.restaurantContact = restaurantContact;
    }
}