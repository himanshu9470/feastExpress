package com.onlinefood.dao;

import com.onlinefood.model.Restaurant;
import java.util.List;

public interface RestaurantDAO {
    // CRUD operations
    void addRestaurant(Restaurant restaurant);
    Restaurant getRestaurantById(int restaurantId);
    void updateRestaurant(Restaurant restaurant);
    void deleteRestaurant(int restaurantId);
    List<Restaurant> getAllRestaurants();
    
    // Business operations
    List<Restaurant> getRestaurantsByCuisine(String cuisineType);
    List<Restaurant> searchRestaurants(String searchTerm);
    List<Restaurant> getTopRatedRestaurants(int limit);
    List<String> getAllCuisineTypes();
    List<Restaurant> getRestaurantsByOwner(int ownerId);
}