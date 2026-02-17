package com.onlinefood.servlet;

import java.io.IOException;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.onlinefood.dao.UserDAO;
import com.onlinefood.daoimplementation.UserDAOImpl;
import com.onlinefood.model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        // Use DAO implementation which manages its own DB connection
        userDAO = new UserDAOImpl();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get parameters from request
        String name = request.getParameter("name");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        try {
            // Check if username already exists
            if (userDAO.isUsernameExists(username)) {
                request.setAttribute("errorMessage", "Username already exists. Please choose a different username.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }

            // Check if email already exists
            if (userDAO.isEmailExists(email)) {
                request.setAttribute("errorMessage", "Email already registered. Please use a different email.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }

            // Create new user object
            User user = new User();
            user.setName(name);
            user.setUserName(username);
            user.setPassword(password); // In real app, hash this password
            user.setEmail(email);
            user.setPhone(phone);
            user.setAddress(address);
            user.setRole("CUSTOMER"); // Default role
            user.setCreatedDate(new Date());

            // Register user
            boolean isRegistered = userDAO.registerUser(user);

            if (isRegistered) {
                // Registration successful
                request.setAttribute("successMessage", "Registration successful! You can now login.");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            } else {
                // Registration failed
                request.setAttribute("errorMessage", "Registration failed. Please try again.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred during registration: " + e.getMessage());
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forward to registration page
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }
}