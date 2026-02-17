package com.onlinefood.model;

public class CartItem {
    private int cartItemId;
    private int userId;
    private int menuItemId;
    private int restaurantId;
    private String itemName;
    private int quantity;
    private double price;
    private String specialInstructions;
    
    public CartItem() {
    }

    public CartItem(int cartItemId, int userId, int menuItemId, int restaurantId, 
                   String itemName, int quantity, double price, String specialInstructions) {
        this.cartItemId = cartItemId;
        this.userId = userId;
        this.menuItemId = menuItemId;
        this.restaurantId = restaurantId;
        this.itemName = itemName;
        this.quantity = quantity;
        this.price = price;
        this.specialInstructions = specialInstructions;
    }

    // Getters and Setters
    public int getCartItemId() {
        return cartItemId;
    }

    public void setCartItemId(int cartItemId) {
        this.cartItemId = cartItemId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getMenuItemId() {
        return menuItemId;
    }

    public void setMenuItemId(int menuItemId) {
        this.menuItemId = menuItemId;
    }

    public int getRestaurantId() {
        return restaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        this.restaurantId = restaurantId;
    }

    public String getItemName() {
        return itemName;
    }

    public void setItemName(String itemName) {
        this.itemName = itemName;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getSpecialInstructions() {
        return specialInstructions;
    }

    public void setSpecialInstructions(String specialInstructions) {
        this.specialInstructions = specialInstructions;
    }
    
    // Helper method to calculate total for this item
    public double getTotalPrice() {
        return price * quantity;
    }
}