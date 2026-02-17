package com.onlinefood.servlet;

import java.io.IOException;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.onlinefood.dao.UserDAO;
import com.onlinefood.daoimplementation.UserDAOImpl;
import com.onlinefood.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAOImpl();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get parameters from request
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            // Authenticate user
            User user = userDAO.authenticateUser(username, password);

            if (user != null) {
                // Update last login date
                user.setLastLoginDate(new Date());
                userDAO.updateUser(user);

                // Create session
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setAttribute("userId", user.getUserId());
                session.setAttribute("userName", user.getUserName());
                session.setAttribute("userRole", user.getRole());
                session.setAttribute("userNameDisplay", user.getName());

                // Set session timeout (30 minutes)
                session.setMaxInactiveInterval(30 * 60);

                // Redirect based on user role
                String role = user.getRole();
                if ("ADMIN".equalsIgnoreCase(role)) {
                    response.sendRedirect("adminDashboard.jsp");
                } else if ("RESTAURANT_OWNER".equalsIgnoreCase(role)) {
                    response.sendRedirect("restaurantDashboard.jsp");
                } else {
                    response.sendRedirect("home.jsp"); // Customer dashboard/home
                }

            } else {
                // Invalid credentials
                request.setAttribute("errorMessage", "Invalid username or password");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred during login: " + e.getMessage());
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is already logged in
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            // User is already logged in, redirect to home
            response.sendRedirect("home.jsp");
            return;
        }

        // Forward to login page
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }
}