package com.onlinefood.dao;

import java.util.List;
import com.onlinefood.model.Order;

public interface OrderDAO {
    List<Order> getOrdersByUserId(int userId);

    Order getOrderById(int orderId);

    int createOrder(Order order);

    void updateOrderStatus(int orderId, String status);

    List<Order> getAllOrders();
}
