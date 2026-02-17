package com.onlinefood.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.onlinefood.dao.MenuDAO;
import com.onlinefood.daoimplementation.MenuDAOImpl;
import com.onlinefood.model.CartItem;
import com.onlinefood.model.MenuItem;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuDAO menuDAO;

    @Override
    public void init() throws ServletException {
        menuDAO = new MenuDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) {
            action = "view";
        }

        switch (action) {
            case "add":
                addToCart(request, response);
                break;
            case "remove":
                removeFromCart(request, response);
                break;
            case "update":
                updateQuantity(request, response);
                break;
            case "clear":
                clearCart(request, response);
                break;
            default:
                viewCart(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    @SuppressWarnings("unchecked")
    private void addToCart(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession(true);

            int itemId = Integer.parseInt(request.getParameter("itemId"));
            int quantity = 1;
            try {
                quantity = Integer.parseInt(request.getParameter("quantity"));
            } catch (NumberFormatException | NullPointerException e) {
                // default 1
            }

            // Get menu item details from DB
            MenuItem menuItem = menuDAO.getMenuItemById(itemId);
            if (menuItem == null) {
                response.sendRedirect("menu");
                return;
            }

            // Get or create cart in session
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            if (cart == null) {
                cart = new ArrayList<>();
            }

            // Check if item already in cart — if so, increase quantity
            boolean found = false;
            for (CartItem ci : cart) {
                if (ci.getMenuItemId() == itemId) {
                    ci.setQuantity(ci.getQuantity() + quantity);
                    found = true;
                    break;
                }
            }

            if (!found) {
                CartItem cartItem = new CartItem();
                cartItem.setMenuItemId(menuItem.getItemId());
                cartItem.setRestaurantId(menuItem.getRestaurantId());
                cartItem.setItemName(menuItem.getName());
                cartItem.setQuantity(quantity);
                cartItem.setPrice(menuItem.getPrice());
                cart.add(cartItem);
            }

            session.setAttribute("cart", cart);
            session.setAttribute("cartCount", cart.size());

            response.sendRedirect("cart");

        } catch (NumberFormatException e) {
            response.sendRedirect("menu");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("menu");
        }
    }

    @SuppressWarnings("unchecked")
    private void removeFromCart(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("cart");
            return;
        }

        int itemId = Integer.parseInt(request.getParameter("itemId"));
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart != null) {
            Iterator<CartItem> it = cart.iterator();
            while (it.hasNext()) {
                CartItem ci = it.next();
                if (ci.getMenuItemId() == itemId) {
                    it.remove();
                    break;
                }
            }
            session.setAttribute("cart", cart);
            session.setAttribute("cartCount", cart.size());
        }

        response.sendRedirect("cart");
    }

    @SuppressWarnings("unchecked")
    private void updateQuantity(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("cart");
            return;
        }

        int itemId = Integer.parseInt(request.getParameter("itemId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart != null) {
            for (CartItem ci : cart) {
                if (ci.getMenuItemId() == itemId) {
                    if (quantity <= 0) {
                        cart.remove(ci);
                    } else {
                        ci.setQuantity(quantity);
                    }
                    break;
                }
            }
            session.setAttribute("cart", cart);
            session.setAttribute("cartCount", cart.size());
        }

        response.sendRedirect("cart");
    }

    private void clearCart(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.removeAttribute("cart");
            session.setAttribute("cartCount", 0);
        }
        response.sendRedirect("cart");
    }

    @SuppressWarnings("unchecked")
    private void viewCart(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(true);
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        double total = 0;
        if (cart != null) {
            for (CartItem ci : cart) {
                total += ci.getTotalPrice();
            }
        }

        request.setAttribute("cartItems", cart);
        request.setAttribute("cartTotal", total);
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }
}
