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
import com.onlinefood.dao.OrderDAO;
import com.onlinefood.dao.RestaurantDAO;
import com.onlinefood.dao.UserDAO;
import com.onlinefood.daoimplementation.MenuDAOImpl;
import com.onlinefood.daoimplementation.OrderDAOImpl;
import com.onlinefood.daoimplementation.RestaurantDAOImpl;
import com.onlinefood.daoimplementation.UserDAOImpl;
import com.onlinefood.model.MenuItem;
import com.onlinefood.model.Order;
import com.onlinefood.model.Restaurant;
import com.onlinefood.model.User;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuDAO menuDAO;
    private OrderDAO orderDAO;
    private RestaurantDAO restaurantDAO;
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        menuDAO = new MenuDAOImpl();
        orderDAO = new OrderDAOImpl();
        restaurantDAO = new RestaurantDAOImpl();
        userDAO = new UserDAOImpl();
    }

    // Check if the current user is admin
    private boolean isAdmin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userRole") == null) {
            response.sendRedirect("login.jsp");
            return false;
        }
        String role = (String) session.getAttribute("userRole");
        if (!"ADMIN".equalsIgnoreCase(role)) {
            response.sendRedirect("home.jsp");
            return false;
        }
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request, response))
            return;

        String action = request.getParameter("action");
        if (action == null)
            action = "dashboard";

        try {
            switch (action) {
                case "dashboard":
                    showDashboard(request, response);
                    break;
                case "manageRestaurants":
                    manageRestaurants(request, response);
                    break;
                case "manageMenu":
                    manageMenu(request, response);
                    break;
                case "manageUsers":
                    manageUsers(request, response);
                    break;
                case "manageOrders":
                    manageOrders(request, response);
                    break;
                case "editRestaurant":
                    editRestaurant(request, response);
                    break;
                case "editMenuItem":
                    editMenuItem(request, response);
                    break;
                case "deleteRestaurant":
                    deleteRestaurant(request, response);
                    break;
                case "deleteMenuItem":
                    deleteMenuItem(request, response);
                    break;
                case "deleteUser":
                    deleteUser(request, response);
                    break;
                default:
                    showDashboard(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Admin error: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request, response))
            return;

        String action = request.getParameter("action");

        try {
            switch (action) {
                case "addRestaurant":
                    addRestaurant(request, response);
                    break;
                case "updateRestaurant":
                    updateRestaurant(request, response);
                    break;
                case "addMenuItem":
                    addMenuItem(request, response);
                    break;
                case "updateMenuItem":
                    updateMenuItem(request, response);
                    break;
                case "updateOrderStatus":
                    updateOrderStatus(request, response);
                    break;
                default:
                    response.sendRedirect("admin?action=dashboard");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Admin error: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    // ==================== Dashboard ====================
    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();
        List<MenuItem> menuItems = menuDAO.getAllMenuItems();
        List<User> users = userDAO.getAllUsers();
        List<Order> orders = orderDAO.getAllOrders();

        request.setAttribute("totalRestaurants", restaurants.size());
        request.setAttribute("totalMenuItems", menuItems.size());
        request.setAttribute("totalUsers", users.size());
        request.setAttribute("totalOrders", orders.size());

        request.getRequestDispatcher("/adminDashboard.jsp").forward(request, response);
    }

    // ==================== Order Management ====================
    private void manageOrders(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<Order> orders = orderDAO.getAllOrders();
        request.setAttribute("orders", orders);
        request.getRequestDispatcher("/adminOrders.jsp").forward(request, response);
    }

    private void updateOrderStatus(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String status = request.getParameter("status");
        orderDAO.updateOrderStatus(orderId, status);
        response.sendRedirect("admin?action=manageOrders&success=Order+%23" + orderId + "+updated+to+" + status);
    }

    // ==================== Restaurant CRUD ====================
    private void manageRestaurants(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();
        request.setAttribute("restaurants", restaurants);
        request.getRequestDispatcher("/adminRestaurants.jsp").forward(request, response);
    }

    private void editRestaurant(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Restaurant restaurant = restaurantDAO.getRestaurantById(id);
        request.setAttribute("restaurant", restaurant);

        // Also load the list for the same page
        List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();
        request.setAttribute("restaurants", restaurants);
        request.setAttribute("editMode", true);

        request.getRequestDispatcher("/adminRestaurants.jsp").forward(request, response);
    }

    private void addRestaurant(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Restaurant restaurant = new Restaurant();
        restaurant.setName(request.getParameter("name"));
        restaurant.setDescription(request.getParameter("description"));
        restaurant.setCuisineType(request.getParameter("cuisineType"));
        restaurant.setAddress(request.getParameter("address"));
        restaurant.setPhone(request.getParameter("phone"));
        restaurant.setEmail(request.getParameter("email"));
        restaurant.setOpeningHours(request.getParameter("openingHours"));
        restaurant.setRating(0.0);
        restaurant.setActive(true);
        restaurant.setImageUrl(request.getParameter("imageUrl"));

        restaurantDAO.addRestaurant(restaurant);
        response.sendRedirect("admin?action=manageRestaurants&success=Restaurant added successfully");
    }

    private void updateRestaurant(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Restaurant restaurant = new Restaurant();
        restaurant.setRestaurantId(Integer.parseInt(request.getParameter("restaurantId")));
        restaurant.setName(request.getParameter("name"));
        restaurant.setDescription(request.getParameter("description"));
        restaurant.setCuisineType(request.getParameter("cuisineType"));
        restaurant.setAddress(request.getParameter("address"));
        restaurant.setPhone(request.getParameter("phone"));
        restaurant.setEmail(request.getParameter("email"));
        restaurant.setOpeningHours(request.getParameter("openingHours"));

        String ratingStr = request.getParameter("rating");
        restaurant.setRating(ratingStr != null && !ratingStr.isEmpty() ? Double.parseDouble(ratingStr) : 0.0);

        restaurant.setActive(
                "on".equals(request.getParameter("isActive")) || "true".equals(request.getParameter("isActive")));
        restaurant.setImageUrl(request.getParameter("imageUrl"));

        restaurantDAO.updateRestaurant(restaurant);
        response.sendRedirect("admin?action=manageRestaurants&success=Restaurant updated successfully");
    }

    private void deleteRestaurant(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        restaurantDAO.deleteRestaurant(id);
        response.sendRedirect("admin?action=manageRestaurants&success=Restaurant deleted successfully");
    }

    // ==================== MenuItem CRUD ====================
    private void manageMenu(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<MenuItem> menuItems = menuDAO.getAllMenuItems();
        List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();
        request.setAttribute("menuItems", menuItems);
        request.setAttribute("restaurants", restaurants);
        request.getRequestDispatcher("/adminMenu.jsp").forward(request, response);
    }

    private void editMenuItem(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        MenuItem menuItem = menuDAO.getMenuItemById(id);
        request.setAttribute("menuItem", menuItem);

        List<MenuItem> menuItems = menuDAO.getAllMenuItems();
        List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();
        request.setAttribute("menuItems", menuItems);
        request.setAttribute("restaurants", restaurants);
        request.setAttribute("editMode", true);

        request.getRequestDispatcher("/adminMenu.jsp").forward(request, response);
    }

    private void addMenuItem(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        MenuItem item = new MenuItem();
        item.setRestaurantId(Integer.parseInt(request.getParameter("restaurantId")));
        item.setName(request.getParameter("name"));
        item.setDescription(request.getParameter("description"));
        item.setCategory(request.getParameter("category"));
        item.setPrice(Double.parseDouble(request.getParameter("price")));
        item.setVegetarian("on".equals(request.getParameter("isVegetarian")));
        item.setAvailable(true);
        item.setImageUrl(request.getParameter("imageUrl"));

        String prepTime = request.getParameter("preparationTime");
        item.setPreparationTime(prepTime != null && !prepTime.isEmpty() ? Integer.parseInt(prepTime) : 0);

        menuDAO.addMenuItem(item);
        response.sendRedirect("admin?action=manageMenu&success=Menu item added successfully");
    }

    private void updateMenuItem(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        MenuItem item = new MenuItem();
        item.setItemId(Integer.parseInt(request.getParameter("itemId")));
        item.setRestaurantId(Integer.parseInt(request.getParameter("restaurantId")));
        item.setName(request.getParameter("name"));
        item.setDescription(request.getParameter("description"));
        item.setCategory(request.getParameter("category"));
        item.setPrice(Double.parseDouble(request.getParameter("price")));
        item.setVegetarian("on".equals(request.getParameter("isVegetarian")));
        item.setAvailable(
                "on".equals(request.getParameter("isAvailable")) || "true".equals(request.getParameter("isAvailable")));
        item.setImageUrl(request.getParameter("imageUrl"));

        String prepTime = request.getParameter("preparationTime");
        item.setPreparationTime(prepTime != null && !prepTime.isEmpty() ? Integer.parseInt(prepTime) : 0);

        menuDAO.updateMenuItem(item);
        response.sendRedirect("admin?action=manageMenu&success=Menu item updated successfully");
    }

    private void deleteMenuItem(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        menuDAO.deleteMenuItem(id);
        response.sendRedirect("admin?action=manageMenu&success=Menu item deleted successfully");
    }

    // ==================== User Management ====================
    private void manageUsers(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<User> users = userDAO.getAllUsers();
        request.setAttribute("users", users);
        request.getRequestDispatcher("/adminUsers.jsp").forward(request, response);
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        userDAO.deleteUser(id);
        response.sendRedirect("admin?action=manageUsers&success=User deleted successfully");
    }
}
