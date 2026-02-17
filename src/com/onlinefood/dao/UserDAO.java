package com.onlinefood.dao;

import java.util.List;

import com.onlinefood.model.User;

public interface UserDAO {
	void addUser(User user);
	User getUser(int userId);
	void updateUser(User user);
	void deleteUser(int userId);
	List<User> getAllUsers();

	boolean isUsernameExists(String username);
	boolean isEmailExists(String email);
	boolean registerUser(User user);
	User authenticateUser(String username, String password);
}
