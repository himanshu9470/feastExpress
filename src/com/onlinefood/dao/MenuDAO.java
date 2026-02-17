package com.onlinefood.dao;

import com.onlinefood.model.MenuItem;
import java.util.List;

public interface MenuDAO {
    // CRUD operations
    void addMenuItem(MenuItem menuItem);
    MenuItem getMenuItemById(int itemId);
    void updateMenuItem(MenuItem menuItem);
    void deleteMenuItem(int itemId);
    List<MenuItem> getAllMenuItems();
    
    // Business operations
    List<MenuItem> getMenuItemsByRestaurant(int restaurantId);
    List<MenuItem> getAvailableMenuItemsByRestaurant(int restaurantId);
    List<MenuItem> getMenuItemsByCategory(String category);
    List<MenuItem> getMenuItemsByCategoryAndRestaurant(String category, int restaurantId);
    List<String> getAllCategories();
    List<String> getCategoriesByRestaurant(int restaurantId);
    List<MenuItem> searchMenuItems(String searchTerm);
    List<MenuItem> filterMenuItems(String category, String cuisineType, Double minPrice, 
                                  Double maxPrice, Boolean vegetarian);
    List<MenuItem> getVegetarianMenuItems();
    boolean updateItemAvailability(int itemId, boolean isAvailable);
    List<MenuItem> getPopularMenuItems(int limit);
}