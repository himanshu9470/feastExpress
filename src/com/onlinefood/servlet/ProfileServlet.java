package com.onlinefood.servlet;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.onlinefood.dao.OrderDAO;
import com.onlinefood.dao.UserDAO;
import com.onlinefood.daoimplementation.OrderDAOImpl;
import com.onlinefood.daoimplementation.UserDAOImpl;
import com.onlinefood.model.Order;
import com.onlinefood.model.User;

@WebServlet("/profile")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, // 1 MB
        maxFileSize = 5 * 1024 * 1024, // 5 MB
        maxRequestSize = 10 * 1024 * 1024 // 10 MB
)
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;
    private OrderDAO orderDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAOImpl();
        orderDAO = new OrderDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp?redirect=profile");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        try {
            // Load user info
            User user = userDAO.getUser(userId);
            request.setAttribute("profileUser", user);

            // Load order history
            List<Order> orders = orderDAO.getOrdersByUserId(userId);
            request.setAttribute("orders", orders);

            // Determine active tab
            String tab = request.getParameter("tab");
            if (tab == null)
                tab = "profile";
            request.setAttribute("activeTab", tab);

            request.getRequestDispatcher("/profile.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error loading profile: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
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
        String action = request.getParameter("action");

        try {
            if ("updateProfile".equals(action)) {
                updateProfile(request, response, userId);
            } else if ("changePassword".equals(action)) {
                changePassword(request, response, userId);
            } else if ("uploadPicture".equals(action)) {
                uploadPicture(request, response, userId);
            } else if ("markReceived".equals(action)) {
                markReceived(request, response, userId);
            } else {
                response.sendRedirect("profile");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("profile?error=An+error+occurred");
        }
    }

    private void updateProfile(HttpServletRequest request, HttpServletResponse response, int userId)
            throws Exception {
        User user = userDAO.getUser(userId);
        if (user == null) {
            response.sendRedirect("profile?error=User+not+found");
            return;
        }

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        if (name != null && !name.trim().isEmpty())
            user.setName(name.trim());
        if (email != null && !email.trim().isEmpty())
            user.setEmail(email.trim());
        if (phone != null)
            user.setPhone(phone.trim());
        if (address != null)
            user.setAddress(address.trim());

        userDAO.updateUser(user);

        // Update session display name
        HttpSession session = request.getSession();
        session.setAttribute("userNameDisplay", user.getName());
        session.setAttribute("user", user);

        response.sendRedirect("profile?tab=profile&success=Profile+updated+successfully");
    }

    private void changePassword(HttpServletRequest request, HttpServletResponse response, int userId)
            throws Exception {
        User user = userDAO.getUser(userId);
        if (user == null) {
            response.sendRedirect("profile?tab=settings&error=User+not+found");
            return;
        }

        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        // Validate current password
        if (!user.getPassword().equals(currentPassword)) {
            response.sendRedirect("profile?tab=settings&error=Current+password+is+incorrect");
            return;
        }

        // Validate new password
        if (newPassword == null || newPassword.length() < 4) {
            response.sendRedirect("profile?tab=settings&error=Password+must+be+at+least+4+characters");
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            response.sendRedirect("profile?tab=settings&error=Passwords+do+not+match");
            return;
        }

        user.setPassword(newPassword);
        userDAO.updateUser(user);

        response.sendRedirect("profile?tab=settings&success=Password+changed+successfully");
    }

    private void uploadPicture(HttpServletRequest request, HttpServletResponse response, int userId)
            throws Exception {
        Part filePart = request.getPart("profilePicture");

        if (filePart == null || filePart.getSize() == 0) {
            response.sendRedirect("profile?error=No+file+selected");
            return;
        }

        // Validate file type
        String contentType = filePart.getContentType();
        if (!contentType.startsWith("image/")) {
            response.sendRedirect("profile?error=Only+image+files+are+allowed");
            return;
        }

        // Create uploads directory
        String uploadDir = getServletContext().getRealPath("/uploads");
        File uploadFolder = new File(uploadDir);
        if (!uploadFolder.exists()) {
            uploadFolder.mkdirs();
        }

        // Generate unique filename
        String fileName = "profile_" + userId + "_" + System.currentTimeMillis() + getExtension(filePart);
        File targetFile = new File(uploadFolder, fileName);

        // Save file
        try (InputStream input = filePart.getInputStream()) {
            Files.copy(input, targetFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
        }

        // Update user profile picture path
        String relativePath = "uploads/" + fileName;
        User user = userDAO.getUser(userId);
        user.setProfilePicture(relativePath);
        userDAO.updateUser(user);

        // Update session
        HttpSession session = request.getSession();
        session.setAttribute("user", user);

        response.sendRedirect("profile?success=Profile+picture+updated");
    }

    private void markReceived(HttpServletRequest request, HttpServletResponse response, int userId)
            throws Exception {
        String orderIdStr = request.getParameter("orderId");
        if (orderIdStr != null) {
            int orderId = Integer.parseInt(orderIdStr);
            // Verify this order belongs to this user
            Order order = orderDAO.getOrderById(orderId);
            if (order != null && order.getUserId() == userId) {
                orderDAO.updateOrderStatus(orderId, "DELIVERED");
                response.sendRedirect("profile?tab=orders&success=Order+marked+as+received");
            } else {
                response.sendRedirect("profile?tab=orders&error=Invalid+order");
            }
        } else {
            response.sendRedirect("profile?tab=orders");
        }
    }

    private String getExtension(Part part) {
        String name = part.getSubmittedFileName();
        if (name != null && name.contains(".")) {
            return name.substring(name.lastIndexOf("."));
        }
        return ".jpg";
    }
}
