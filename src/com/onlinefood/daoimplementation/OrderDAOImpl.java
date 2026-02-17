package com.onlinefood.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.onlinefood.dao.OrderDAO;
import com.onlinefood.model.Order;
import com.onlinefood.model.OrderItem;
import com.onlinefood.utility.DBConnection;

public class OrderDAOImpl implements OrderDAO {

    private static final String GET_ORDERS_BY_USER = "SELECT o.*, r.name AS restaurant_name FROM orders o " +
            "LEFT JOIN restaurants r ON o.restaurant_id = r.restaurant_id " +
            "WHERE o.user_id = ? ORDER BY o.created_at DESC";

    private static final String GET_ORDER_BY_ID = "SELECT o.*, r.name AS restaurant_name FROM orders o " +
            "LEFT JOIN restaurants r ON o.restaurant_id = r.restaurant_id " +
            "WHERE o.order_id = ?";

    private static final String GET_ORDER_ITEMS = "SELECT oi.*, mi.name AS item_name FROM order_items oi " +
            "LEFT JOIN menu_items mi ON oi.menu_item_id = mi.item_id " +
            "WHERE oi.order_id = ?";

    private static final String INSERT_ORDER = "INSERT INTO orders (user_id, restaurant_id, total_amount, status) VALUES (?, ?, ?, ?)";

    private static final String INSERT_ORDER_ITEM = "INSERT INTO order_items (order_id, menu_item_id, quantity, price) VALUES (?, ?, ?, ?)";

    @Override
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(GET_ORDERS_BY_USER)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order order = extractOrder(rs);
                    // Load order items
                    order.setOrderItems(getOrderItems(order.getOrderId()));
                    orders.add(order);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orders;
    }

    @Override
    public Order getOrderById(int orderId) {
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(GET_ORDER_BY_ID)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Order order = extractOrder(rs);
                    order.setOrderItems(getOrderItems(orderId));
                    return order;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public int createOrder(Order order) {
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(INSERT_ORDER, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, order.getUserId());
            ps.setInt(2, order.getRestaurantId());
            ps.setDouble(3, order.getTotalAmount());
            ps.setString(4, order.getStatus() != null ? order.getStatus() : "PENDING");
            int rows = ps.executeUpdate();
            if (rows > 0) {
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) {
                        int orderId = keys.getInt(1);
                        // Insert order items
                        if (order.getOrderItems() != null) {
                            for (OrderItem item : order.getOrderItems()) {
                                insertOrderItem(orderId, item);
                            }
                        }
                        return orderId;
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    private void insertOrderItem(int orderId, OrderItem item) {
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(INSERT_ORDER_ITEM)) {
            ps.setInt(1, orderId);
            ps.setInt(2, item.getMenuItemId());
            ps.setInt(3, item.getQuantity());
            ps.setDouble(4, item.getPrice());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private List<OrderItem> getOrderItems(int orderId) {
        List<OrderItem> items = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(GET_ORDER_ITEMS)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem item = new OrderItem();
                    item.setOrderItemId(rs.getInt("order_item_id"));
                    item.setOrderId(rs.getInt("order_id"));
                    item.setMenuItemId(rs.getInt("menu_item_id"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setPrice(rs.getDouble("price"));
                    try {
                        item.setItemName(rs.getString("item_name"));
                    } catch (Exception ignored) {
                    }
                    items.add(item);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return items;
    }

    private Order extractOrder(ResultSet rs) throws Exception {
        Order order = new Order();
        order.setOrderId(rs.getInt("order_id"));
        order.setUserId(rs.getInt("user_id"));
        order.setRestaurantId(rs.getInt("restaurant_id"));
        order.setTotalAmount(rs.getDouble("total_amount"));
        order.setStatus(rs.getString("status"));
        java.sql.Timestamp ts = rs.getTimestamp("created_at");
        if (ts != null) {
            order.setOrderDate(new java.util.Date(ts.getTime()));
        }
        // Try to get restaurant name and store in deliveryAddress temporarily
        try {
            String restaurantName = rs.getString("restaurant_name");
            if (restaurantName != null) {
                order.setDeliveryAddress(restaurantName); // reuse field for display
            }
        } catch (Exception ignored) {
        }
        return order;
    }

    @Override
    public void updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE orders SET status = ? WHERE order_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, orderId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, r.name AS restaurant_name, u.name AS customer_name " +
                "FROM orders o " +
                "LEFT JOIN restaurants r ON o.restaurant_id = r.restaurant_id " +
                "LEFT JOIN `user` u ON o.user_id = u.userId " +
                "ORDER BY o.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Order order = extractOrder(rs);
                // Store customer name in specialInstructions field for display
                try {
                    String customerName = rs.getString("customer_name");
                    if (customerName != null) {
                        order.setSpecialInstructions(customerName);
                    }
                } catch (Exception ignored) {
                }
                order.setOrderItems(getOrderItems(order.getOrderId()));
                orders.add(order);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orders;
    }
}
