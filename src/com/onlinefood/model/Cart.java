package com.onlinefood.model;

import java.util.List;

public class Cart {
    private int cartId;
    private int userId;
    private List<CartItem> cartItems;
    private double totalAmount;
    
    public Cart() {
    }

	public Cart(int cartId, int userId, List<CartItem> cartItems, double totalAmount) {
		super();
		this.cartId = cartId;
		this.userId = userId;
		this.cartItems = cartItems;
		this.totalAmount = totalAmount;
	}

	public int getCartId() {
		return cartId;
	}

	public void setCartId(int cartId) {
		this.cartId = cartId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public List<CartItem> getCartItems() {
		return cartItems;
	}

	public void setCartItems(List<CartItem> cartItems) {
		this.cartItems = cartItems;
	}

	public double getTotalAmount() {
		return totalAmount;
	}

	public void setTotalAmount(double totalAmount) {
		this.totalAmount = totalAmount;
	}

    // Constructor, Getters and Setters
    
    
}