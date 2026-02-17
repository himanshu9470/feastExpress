package com.onlinefood.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.onlinefood.dao.RestaurantDAO;
import com.onlinefood.model.Restaurant;
import com.onlinefood.utility.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

    @Override
    public void addRestaurant(Restaurant restaurant) {
        String sql = "INSERT INTO restaurants (name, description, cuisine_type, address, " +
                "phone, email, opening_hours, rating, is_active, image_url) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, restaurant.getName());
            stmt.setString(2, restaurant.getDescription());
            stmt.setString(3, restaurant.getCuisineType());
            stmt.setString(4, restaurant.getAddress());
            stmt.setString(5, restaurant.getPhone());
            stmt.setString(6, restaurant.getEmail());
            stmt.setString(7, restaurant.getOpeningHours());
            stmt.setDouble(8, restaurant.getRating());
            stmt.setBoolean(9, restaurant.isActive());
            stmt.setString(10, restaurant.getImageUrl());

            int affectedRows = stmt.executeUpdate();

            if (affectedRows > 0) {
                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        restaurant.setRestaurantId(generatedKeys.getInt(1));
                    }
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error adding restaurant", e);
        }
    }

    @Override
    public Restaurant getRestaurantById(int restaurantId) {
        String sql = "SELECT * FROM restaurants WHERE restaurant_id = ? AND is_active = true";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, restaurantId);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return extractRestaurantFromResultSet(rs);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting restaurant by ID", e);
        }
        return null;
    }

    @Override
    public void updateRestaurant(Restaurant restaurant) {
        String sql = "UPDATE restaurants SET name = ?, description = ?, cuisine_type = ?, " +
                "address = ?, phone = ?, email = ?, opening_hours = ?, rating = ?, " +
                "is_active = ?, image_url = ? WHERE restaurant_id = ?";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, restaurant.getName());
            stmt.setString(2, restaurant.getDescription());
            stmt.setString(3, restaurant.getCuisineType());
            stmt.setString(4, restaurant.getAddress());
            stmt.setString(5, restaurant.getPhone());
            stmt.setString(6, restaurant.getEmail());
            stmt.setString(7, restaurant.getOpeningHours());
            stmt.setDouble(8, restaurant.getRating());
            stmt.setBoolean(9, restaurant.isActive());
            stmt.setString(10, restaurant.getImageUrl());
            stmt.setInt(11, restaurant.getRestaurantId());

            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Error updating restaurant", e);
        }
    }

    @Override
    public void deleteRestaurant(int restaurantId) {
        String sql = "UPDATE restaurants SET is_active = false WHERE restaurant_id = ?";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, restaurantId);
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Error deleting restaurant", e);
        }
    }

    @Override
    public List<Restaurant> getAllRestaurants() {
        List<Restaurant> restaurants = new ArrayList<>();
        String sql = "SELECT * FROM restaurants WHERE is_active = true ORDER BY name";

        try (Connection connection = DBConnection.getConnection();
                Statement stmt = connection.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                restaurants.add(extractRestaurantFromResultSet(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting all restaurants", e);
        }
        return restaurants;
    }

    @Override
    public List<Restaurant> getRestaurantsByCuisine(String cuisineType) {
        List<Restaurant> restaurants = new ArrayList<>();
        String sql = "SELECT * FROM restaurants WHERE cuisine_type = ? AND is_active = true ORDER BY name";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, cuisineType);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    restaurants.add(extractRestaurantFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting restaurants by cuisine", e);
        }
        return restaurants;
    }

    @Override
    public List<Restaurant> searchRestaurants(String searchTerm) {
        List<Restaurant> restaurants = new ArrayList<>();
        String sql = "SELECT * FROM restaurants WHERE (name LIKE ? OR description LIKE ?) " +
                "AND is_active = true ORDER BY name";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            String searchPattern = "%" + searchTerm + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    restaurants.add(extractRestaurantFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error searching restaurants", e);
        }
        return restaurants;
    }

    @Override
    public List<Restaurant> getTopRatedRestaurants(int limit) {
        List<Restaurant> restaurants = new ArrayList<>();
        String sql = "SELECT * FROM restaurants WHERE is_active = true " +
                "ORDER BY rating DESC LIMIT ?";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, limit);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    restaurants.add(extractRestaurantFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting top rated restaurants", e);
        }
        return restaurants;
    }

    @Override
    public List<String> getAllCuisineTypes() {
        List<String> cuisineTypes = new ArrayList<>();
        String sql = "SELECT DISTINCT cuisine_type FROM restaurants WHERE is_active = true ORDER BY cuisine_type";

        try (Connection connection = DBConnection.getConnection();
                Statement stmt = connection.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                cuisineTypes.add(rs.getString("cuisine_type"));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting all cuisine types", e);
        }
        return cuisineTypes;
    }

    @Override
    public List<Restaurant> getRestaurantsByOwner(int ownerId) {
        List<Restaurant> restaurants = new ArrayList<>();
        String sql = "SELECT r.* FROM restaurants r " +
                "INNER JOIN user_restaurants ur ON r.restaurant_id = ur.restaurant_id " +
                "WHERE ur.user_id = ? AND r.is_active = true ORDER BY r.name";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, ownerId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    restaurants.add(extractRestaurantFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting restaurants by owner", e);
        }
        return restaurants;
    }

    // Helper method to extract Restaurant from ResultSet
    private Restaurant extractRestaurantFromResultSet(ResultSet rs) throws SQLException {
        Restaurant restaurant = new Restaurant();
        restaurant.setRestaurantId(rs.getInt("restaurant_id"));
        restaurant.setName(rs.getString("name"));
        restaurant.setDescription(rs.getString("description"));
        restaurant.setCuisineType(rs.getString("cuisine_type"));
        restaurant.setAddress(rs.getString("address"));
        restaurant.setPhone(rs.getString("phone"));
        restaurant.setEmail(rs.getString("email"));
        restaurant.setOpeningHours(rs.getString("opening_hours"));
        restaurant.setRating(rs.getDouble("rating"));
        restaurant.setActive(rs.getBoolean("is_active"));
        restaurant.setImageUrl(rs.getString("image_url"));
        return restaurant;
    }
}