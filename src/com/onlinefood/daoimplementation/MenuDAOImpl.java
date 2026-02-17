package com.onlinefood.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.onlinefood.dao.MenuDAO;
import com.onlinefood.model.MenuItem;
import com.onlinefood.utility.DBConnection;

public class MenuDAOImpl implements MenuDAO {

    @Override
    public void addMenuItem(MenuItem menuItem) {
        String sql = "INSERT INTO menu_items (restaurant_id, name, description, category, " +
                "price, is_vegetarian, is_available, image_url, preparation_time) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setInt(1, menuItem.getRestaurantId());
            stmt.setString(2, menuItem.getName());
            stmt.setString(3, menuItem.getDescription());
            stmt.setString(4, menuItem.getCategory());
            stmt.setDouble(5, menuItem.getPrice());
            stmt.setBoolean(6, menuItem.isVegetarian());
            stmt.setBoolean(7, menuItem.isAvailable());
            stmt.setString(8, menuItem.getImageUrl());
            stmt.setInt(9, menuItem.getPreparationTime());

            int affectedRows = stmt.executeUpdate();

            if (affectedRows > 0) {
                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        menuItem.setItemId(generatedKeys.getInt(1));
                    }
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error adding menu item", e);
        }
    }

    @Override
    public MenuItem getMenuItemById(int itemId) {
        String sql = "SELECT * FROM menu_items WHERE item_id = ?";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, itemId);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return extractMenuItemFromResultSet(rs);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting menu item by ID", e);
        }
        return null;
    }

    @Override
    public void updateMenuItem(MenuItem menuItem) {
        String sql = "UPDATE menu_items SET name = ?, description = ?, category = ?, " +
                "price = ?, is_vegetarian = ?, is_available = ?, image_url = ?, " +
                "preparation_time = ? WHERE item_id = ?";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, menuItem.getName());
            stmt.setString(2, menuItem.getDescription());
            stmt.setString(3, menuItem.getCategory());
            stmt.setDouble(4, menuItem.getPrice());
            stmt.setBoolean(5, menuItem.isVegetarian());
            stmt.setBoolean(6, menuItem.isAvailable());
            stmt.setString(7, menuItem.getImageUrl());
            stmt.setInt(8, menuItem.getPreparationTime());
            stmt.setInt(9, menuItem.getItemId());

            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Error updating menu item", e);
        }
    }

    @Override
    public void deleteMenuItem(int itemId) {
        String sql = "DELETE FROM menu_items WHERE item_id = ?";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, itemId);
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Error deleting menu item", e);
        }
    }

    @Override
    public List<MenuItem> getAllMenuItems() {
        List<MenuItem> menuItems = new ArrayList<>();
        String sql = "SELECT * FROM menu_items WHERE is_available = true ORDER BY restaurant_id, category, name";

        try (Connection connection = DBConnection.getConnection();
                Statement stmt = connection.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                menuItems.add(extractMenuItemFromResultSet(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting all menu items", e);
        }
        return menuItems;
    }

    @Override
    public List<MenuItem> getMenuItemsByRestaurant(int restaurantId) {
        List<MenuItem> menuItems = new ArrayList<>();
        String sql = "SELECT * FROM menu_items WHERE restaurant_id = ? ORDER BY category, name";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, restaurantId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    menuItems.add(extractMenuItemFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting menu items by restaurant", e);
        }
        return menuItems;
    }

    @Override
    public List<MenuItem> getAvailableMenuItemsByRestaurant(int restaurantId) {
        List<MenuItem> menuItems = new ArrayList<>();
        String sql = "SELECT * FROM menu_items WHERE restaurant_id = ? AND is_available = true " +
                "ORDER BY category, name";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, restaurantId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    menuItems.add(extractMenuItemFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting available menu items by restaurant", e);
        }
        return menuItems;
    }

    @Override
    public List<MenuItem> getMenuItemsByCategory(String category) {
        List<MenuItem> menuItems = new ArrayList<>();
        String sql = "SELECT * FROM menu_items WHERE category = ? AND is_available = true " +
                "ORDER BY name";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, category);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    menuItems.add(extractMenuItemFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting menu items by category", e);
        }
        return menuItems;
    }

    @Override
    public List<MenuItem> getMenuItemsByCategoryAndRestaurant(String category, int restaurantId) {
        List<MenuItem> menuItems = new ArrayList<>();
        String sql = "SELECT * FROM menu_items WHERE category = ? AND restaurant_id = ? " +
                "AND is_available = true ORDER BY name";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, category);
            stmt.setInt(2, restaurantId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    menuItems.add(extractMenuItemFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting menu items by category and restaurant", e);
        }
        return menuItems;
    }

    @Override
    public List<String> getAllCategories() {
        List<String> categories = new ArrayList<>();
        String sql = "SELECT DISTINCT category FROM menu_items WHERE is_available = true ORDER BY category";

        try (Connection connection = DBConnection.getConnection();
                Statement stmt = connection.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                categories.add(rs.getString("category"));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting all categories", e);
        }
        return categories;
    }

    @Override
    public List<String> getCategoriesByRestaurant(int restaurantId) {
        List<String> categories = new ArrayList<>();
        String sql = "SELECT DISTINCT category FROM menu_items WHERE restaurant_id = ? " +
                "AND is_available = true ORDER BY category";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, restaurantId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    categories.add(rs.getString("category"));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting categories by restaurant", e);
        }
        return categories;
    }

    @Override
    public List<MenuItem> searchMenuItems(String searchTerm) {
        List<MenuItem> menuItems = new ArrayList<>();
        String sql = "SELECT * FROM menu_items WHERE (name LIKE ? OR description LIKE ?) " +
                "AND is_available = true ORDER BY name";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            String searchPattern = "%" + searchTerm + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    menuItems.add(extractMenuItemFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error searching menu items", e);
        }
        return menuItems;
    }

    @Override
    public List<MenuItem> filterMenuItems(String category, String cuisineType,
            Double minPrice, Double maxPrice,
            Boolean vegetarian) {
        List<MenuItem> menuItems = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT mi.* FROM menu_items mi " +
                        "INNER JOIN restaurants r ON mi.restaurant_id = r.restaurant_id " +
                        "WHERE mi.is_available = true AND r.is_active = true");

        List<Object> parameters = new ArrayList<>();

        if (category != null && !category.isEmpty()) {
            sql.append(" AND mi.category = ?");
            parameters.add(category);
        }

        if (cuisineType != null && !cuisineType.isEmpty()) {
            sql.append(" AND r.cuisine_type = ?");
            parameters.add(cuisineType);
        }

        if (minPrice != null) {
            sql.append(" AND mi.price >= ?");
            parameters.add(minPrice);
        }

        if (maxPrice != null) {
            sql.append(" AND mi.price <= ?");
            parameters.add(maxPrice);
        }

        if (vegetarian != null) {
            sql.append(" AND mi.is_vegetarian = ?");
            parameters.add(vegetarian);
        }

        sql.append(" ORDER BY mi.name");

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql.toString())) {
            for (int i = 0; i < parameters.size(); i++) {
                stmt.setObject(i + 1, parameters.get(i));
            }

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    menuItems.add(extractMenuItemFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error filtering menu items", e);
        }
        return menuItems;
    }

    @Override
    public List<MenuItem> getVegetarianMenuItems() {
        List<MenuItem> menuItems = new ArrayList<>();
        String sql = "SELECT * FROM menu_items WHERE is_vegetarian = true AND is_available = true " +
                "ORDER BY name";

        try (Connection connection = DBConnection.getConnection();
                Statement stmt = connection.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                menuItems.add(extractMenuItemFromResultSet(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting vegetarian menu items", e);
        }
        return menuItems;
    }

    @Override
    public boolean updateItemAvailability(int itemId, boolean isAvailable) {
        String sql = "UPDATE menu_items SET is_available = ? WHERE item_id = ?";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setBoolean(1, isAvailable);
            stmt.setInt(2, itemId);

            int rows = stmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            throw new RuntimeException("Error updating item availability", e);
        }
    }

    @Override
    public List<MenuItem> getPopularMenuItems(int limit) {
        List<MenuItem> menuItems = new ArrayList<>();
        String sql = "SELECT mi.*, COUNT(oi.order_item_id) as order_count " +
                "FROM menu_items mi " +
                "LEFT JOIN order_items oi ON mi.item_id = oi.menu_item_id " +
                "WHERE mi.is_available = true " +
                "GROUP BY mi.item_id " +
                "ORDER BY order_count DESC LIMIT ?";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, limit);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    menuItems.add(extractMenuItemFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error getting popular menu items", e);
        }
        return menuItems;
    }

    // Helper method to extract MenuItem from ResultSet
    private MenuItem extractMenuItemFromResultSet(ResultSet rs) throws SQLException {
        MenuItem menuItem = new MenuItem();
        menuItem.setItemId(rs.getInt("item_id"));
        menuItem.setRestaurantId(rs.getInt("restaurant_id"));
        menuItem.setName(rs.getString("name"));
        menuItem.setDescription(rs.getString("description"));
        menuItem.setCategory(rs.getString("category"));
        menuItem.setPrice(rs.getDouble("price"));
        menuItem.setVegetarian(rs.getBoolean("is_vegetarian"));
        menuItem.setAvailable(rs.getBoolean("is_available"));
        menuItem.setImageUrl(rs.getString("image_url"));
        menuItem.setPreparationTime(rs.getInt("preparation_time"));
        return menuItem;
    }
}