package com.onlinefood.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.onlinefood.dao.OrderDAO;
import com.onlinefood.daoimplementation.OrderDAOImpl;
import com.onlinefood.model.CartItem;
import com.onlinefood.model.Order;
import com.onlinefood.model.OrderItem;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO;

    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp?redirect=cart");
            return;
        }

        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        double total = 0;
        for (CartItem ci : cart) {
            total += ci.getTotalPrice();
        }

        request.setAttribute("cartItems", cart);
        request.setAttribute("cartTotal", total);
        request.getRequestDispatcher("/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        // Calculate total
        double total = 0;
        int itemCount = 0;
        int restaurantId = 0;
        for (CartItem ci : cart) {
            total += ci.getTotalPrice();
            itemCount += ci.getQuantity();
            if (restaurantId == 0) {
                restaurantId = ci.getRestaurantId();
            }
        }

        String deliveryAddress = request.getParameter("deliveryAddress");
        String paymentMethod = request.getParameter("paymentMethod");

        // Build Order object
        Order order = new Order();
        order.setUserId(userId);
        order.setRestaurantId(restaurantId);
        order.setTotalAmount(total);
        order.setStatus("PENDING");
        order.setDeliveryAddress(deliveryAddress);
        order.setPaymentMethod(paymentMethod != null ? paymentMethod : "Cash on Delivery");

        // Build OrderItem list
        List<OrderItem> orderItems = new ArrayList<>();
        for (CartItem ci : cart) {
            OrderItem oi = new OrderItem();
            oi.setMenuItemId(ci.getMenuItemId());
            oi.setItemName(ci.getItemName());
            oi.setQuantity(ci.getQuantity());
            oi.setPrice(ci.getPrice());
            oi.setSpecialInstructions(ci.getSpecialInstructions());
            orderItems.add(oi);
        }
        order.setOrderItems(orderItems);

        // Save to database
        int orderId = orderDAO.createOrder(order);

        // Set confirmation attributes
        request.setAttribute("orderNumber", orderId > 0 ? orderId : System.currentTimeMillis());
        request.setAttribute("orderTotal", total);
        request.setAttribute("itemCount", itemCount);
        request.setAttribute("deliveryAddress", deliveryAddress);
        request.setAttribute("paymentMethod", paymentMethod != null ? paymentMethod : "Cash on Delivery");

        // Clear the cart
        session.removeAttribute("cart");
        session.setAttribute("cartCount", 0);

        request.getRequestDispatcher("/orderConfirmation.jsp").forward(request, response);
    }
}
