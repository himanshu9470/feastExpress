package com.onlinefood.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.onlinefood.dao.RestaurantDAO;
import com.onlinefood.daoimplementation.RestaurantDAOImpl;
import com.onlinefood.model.Restaurant;

@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RestaurantDAO restaurantDAO;

    @Override
    public void init() throws ServletException {
        restaurantDAO = new RestaurantDAOImpl();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if ("search".equals(action)) {
                String query = request.getParameter("query");
                List<Restaurant> restaurants = restaurantDAO.searchRestaurants(query != null ? query : "");
                request.setAttribute("restaurants", restaurants);
                request.setAttribute("searchQuery", query);
            } else {
                List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();
                request.setAttribute("restaurants", restaurants);
            }

            List<String> cuisineTypes = restaurantDAO.getAllCuisineTypes();
            request.setAttribute("cuisineTypes", cuisineTypes);

            request.getRequestDispatcher("/restaurants.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error loading restaurants: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}
