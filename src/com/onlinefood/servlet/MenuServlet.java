package com.onlinefood.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.onlinefood.dao.MenuDAO;
import com.onlinefood.dao.RestaurantDAO;
import com.onlinefood.daoimplementation.MenuDAOImpl;
import com.onlinefood.daoimplementation.RestaurantDAOImpl;
import com.onlinefood.model.MenuItem;
import com.onlinefood.model.Restaurant;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuDAO menuDAO;
    private RestaurantDAO restaurantDAO;

    @Override
    public void init() throws ServletException {
        // Instantiate DAO implementations (they manage DB connection internally)
        menuDAO = new MenuDAOImpl();
        restaurantDAO = new RestaurantDAOImpl();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if (action == null) {
                action = "view";
            }

            switch (action) {
                case "view":
                    viewMenu(request, response);
                    break;
                case "viewByRestaurant":
                    viewMenuByRestaurant(request, response);
                    break;
                case "viewItem":
                    viewMenuItem(request, response);
                    break;
                case "addToCart":
                    addToCart(request, response);
                    break;
                case "filter":
                    filterMenu(request, response);
                    break;
                default:
                    viewMenu(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error loading menu: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void viewMenu(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get all restaurants with their menus
            List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();
            request.setAttribute("restaurants", restaurants);

            // Get all menu items
            List<MenuItem> allMenuItems = menuDAO.getAllMenuItems();
            request.setAttribute("menuItems", allMenuItems);

            // Get categories for filter
            List<String> categories = menuDAO.getAllCategories();
            request.setAttribute("categories", categories);

            request.getRequestDispatcher("/menu.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void viewMenuByRestaurant(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));

            // Get restaurant details
            Restaurant restaurant = restaurantDAO.getRestaurantById(restaurantId);
            if (restaurant == null) {
                request.setAttribute("errorMessage", "Restaurant not found");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
                return;
            }

            // Get menu items for this restaurant
            List<MenuItem> menuItems = menuDAO.getMenuItemsByRestaurant(restaurantId);

            // Get categories for this restaurant
            List<String> categories = menuDAO.getCategoriesByRestaurant(restaurantId);

            request.setAttribute("restaurant", restaurant);
            request.setAttribute("menuItems", menuItems);
            request.setAttribute("categories", categories);

            request.getRequestDispatcher("/restaurantMenu.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid restaurant ID");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void viewMenuItem(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int itemId = Integer.parseInt(request.getParameter("itemId"));

            // Get menu item details
            MenuItem menuItem = menuDAO.getMenuItemById(itemId);
            if (menuItem == null) {
                request.setAttribute("errorMessage", "Menu item not found");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
                return;
            }

            // Get restaurant details
            Restaurant restaurant = restaurantDAO.getRestaurantById(menuItem.getRestaurantId());

            request.setAttribute("menuItem", menuItem);
            request.setAttribute("restaurant", restaurant);

            request.getRequestDispatcher("/menuItemDetails.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid item ID");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @SuppressWarnings("unchecked")
    private void addToCart(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("userId") == null) {
                // User not logged in, redirect to login
                response.sendRedirect("login.jsp?redirect=menu");
                return;
            }

            int itemId = Integer.parseInt(request.getParameter("itemId"));
            int quantity = 1;
            try {
                quantity = Integer.parseInt(request.getParameter("quantity"));
            } catch (NumberFormatException | NullPointerException ex) {
                // default 1
            }
            String specialInstructions = request.getParameter("specialInstructions");

            // Get menu item to get price
            MenuItem menuItem = menuDAO.getMenuItemById(itemId);
            if (menuItem == null) {
                request.setAttribute("errorMessage", "Menu item not found");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
                return;
            }

            // Check if item is available
            if (!menuItem.isAvailable()) {
                request.setAttribute("errorMessage", "This item is currently unavailable");
                request.getRequestDispatcher("/menuItemDetails.jsp?itemId=" + itemId).forward(request, response);
                return;
            }

            // Session-based cart
            java.util.List<com.onlinefood.model.CartItem> cart = (java.util.List<com.onlinefood.model.CartItem>) session
                    .getAttribute("cart");
            if (cart == null) {
                cart = new java.util.ArrayList<>();
            }

            // Check if item already in cart
            boolean found = false;
            for (com.onlinefood.model.CartItem ci : cart) {
                if (ci.getMenuItemId() == itemId) {
                    ci.setQuantity(ci.getQuantity() + quantity);
                    found = true;
                    break;
                }
            }

            if (!found) {
                com.onlinefood.model.CartItem cartItem = new com.onlinefood.model.CartItem();
                cartItem.setMenuItemId(menuItem.getItemId());
                cartItem.setRestaurantId(menuItem.getRestaurantId());
                cartItem.setItemName(menuItem.getName());
                cartItem.setQuantity(quantity);
                cartItem.setPrice(menuItem.getPrice());
                cartItem.setSpecialInstructions(specialInstructions);
                cart.add(cartItem);
            }

            session.setAttribute("cart", cart);
            session.setAttribute("cartCount", cart.size());

            response.sendRedirect("cart");

        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid input");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void filterMenu(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String category = request.getParameter("category");
            String cuisineType = request.getParameter("cuisineType");
            Double minPrice = null;
            Double maxPrice = null;
            Boolean vegetarian = null;

            try {
                minPrice = Double.parseDouble(request.getParameter("minPrice"));
            } catch (NumberFormatException | NullPointerException e) {
                // minPrice remains null
            }

            try {
                maxPrice = Double.parseDouble(request.getParameter("maxPrice"));
            } catch (NumberFormatException | NullPointerException e) {
                // maxPrice remains null
            }

            if (request.getParameter("vegetarian") != null) {
                vegetarian = Boolean.parseBoolean(request.getParameter("vegetarian"));
            }

            // Filter menu items
            List<MenuItem> filteredItems = menuDAO.filterMenuItems(category, cuisineType,
                    minPrice, maxPrice, vegetarian);

            // Get all restaurants
            List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();

            // Get categories for filter
            List<String> categories = menuDAO.getAllCategories();

            request.setAttribute("menuItems", filteredItems);
            request.setAttribute("restaurants", restaurants);
            request.setAttribute("categories", categories);
            request.setAttribute("selectedCategory", category);
            request.setAttribute("selectedCuisine", cuisineType);
            request.setAttribute("selectedMinPrice", minPrice);
            request.setAttribute("selectedMaxPrice", maxPrice);
            request.setAttribute("selectedVegetarian", vegetarian);

            request.getRequestDispatcher("/menu.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}