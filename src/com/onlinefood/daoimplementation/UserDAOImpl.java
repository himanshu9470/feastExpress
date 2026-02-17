package com.onlinefood.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.onlinefood.dao.UserDAO;
import com.onlinefood.model.User;
import com.onlinefood.utility.DBConnection;

public class UserDAOImpl implements UserDAO {

	private static final String INSERT_USER_QUERY = "INSERT into `user` (`name`,`username`, `password`, `email`, `phone`, `address`, `role`)   values(?,?,?,?,?,?,?)";
	private static final String GET_USER_QUERY = "SELECT * FROM `user` WHERE `userId` = ?";
	private static final String UPDATE_USER_QUERY = "UPDATE `user` SET `name` = ?, `password` = ?, `phone` = ?, `address` = ?, `role` = ?, `last_login_date` = ?, `email` = ?, `profile_picture` = ? WHERE `userId` = ?";
	private static final String DELETE_USER_QUERY = "DELETE FROM `user` WHERE `userId` = ?";
	private static final String GET_ALL_USER_QUERY = "SELECT * FROM `user`";
	private static final String SELECT_BY_USERNAME = "SELECT * FROM `user` WHERE `username` = ?";
	private static final String SELECT_BY_EMAIL = "SELECT * FROM `user` WHERE `email` = ?";

	@Override
	public void addUser(User user) {
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement prepareStatement = connection.prepareStatement(INSERT_USER_QUERY);) {
			prepareStatement.setString(1, user.getName());
			prepareStatement.setString(2, user.getUserName());
			prepareStatement.setString(3, user.getPassword());
			prepareStatement.setString(4, user.getEmail());
			prepareStatement.setString(5, user.getPhone());
			prepareStatement.setString(6, user.getAddress());
			prepareStatement.setString(7, user.getRole());
			int res = prepareStatement.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public boolean isUsernameExists(String username) {
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement ps = connection.prepareStatement(SELECT_BY_USERNAME)) {
			ps.setString(1, username);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public boolean isEmailExists(String email) {
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement ps = connection.prepareStatement(SELECT_BY_EMAIL)) {
			ps.setString(1, email);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public boolean registerUser(User user) {
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement prepareStatement = connection.prepareStatement(INSERT_USER_QUERY,
						Statement.RETURN_GENERATED_KEYS);) {
			prepareStatement.setString(1, user.getName());
			prepareStatement.setString(2, user.getUserName());
			prepareStatement.setString(3, user.getPassword());
			prepareStatement.setString(4, user.getEmail());
			prepareStatement.setString(5, user.getPhone());
			prepareStatement.setString(6, user.getAddress());
			prepareStatement.setString(7, user.getRole());
			int res = prepareStatement.executeUpdate();
			if (res > 0) {
				try (ResultSet keys = prepareStatement.getGeneratedKeys()) {
					if (keys.next()) {
						user.setUserId(keys.getInt(1));
					}
				}
				return true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public User authenticateUser(String username, String password) {
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement ps = connection.prepareStatement(SELECT_BY_USERNAME)) {
			ps.setString(1, username);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					String dbPass = rs.getString("password");
					if (dbPass != null && dbPass.equals(password)) {
						return extractUser(rs);
					}
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	@Override
	public User getUser(int userId) {
		User user = null;

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement prepareStatement = connection.prepareStatement(GET_USER_QUERY);) {

			prepareStatement.setInt(1, userId);
			ResultSet res = prepareStatement.executeQuery();

			if (res.next()) {
				user = extractUser(res);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return user;
	}

	@Override
	public void updateUser(User user) {
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement prepareStatement = connection.prepareStatement(UPDATE_USER_QUERY)) {
			prepareStatement.setString(1, user.getName());
			prepareStatement.setString(2, user.getPassword());
			prepareStatement.setString(3, user.getPhone());
			prepareStatement.setString(4, user.getAddress());
			prepareStatement.setString(5, user.getRole());
			if (user.getLastLoginDate() != null) {
				prepareStatement.setTimestamp(6, new java.sql.Timestamp(user.getLastLoginDate().getTime()));
			} else {
				prepareStatement.setNull(6, java.sql.Types.TIMESTAMP);
			}
			prepareStatement.setString(7, user.getEmail());
			prepareStatement.setString(8, user.getProfilePicture());
			prepareStatement.setInt(9, user.getUserId());
			prepareStatement.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteUser(int userId) {

		try {
			Connection connection = DBConnection.getConnection();
			PreparedStatement prepareStatement = connection.prepareStatement(DELETE_USER_QUERY);

			prepareStatement.setInt(1, userId);

			prepareStatement.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public List<User> getAllUsers() {

		ArrayList<User> usersList = new ArrayList<User>();

		try {
			Connection connection = DBConnection.getConnection();
			Statement statement = connection.createStatement();

			ResultSet res = statement.executeQuery(GET_ALL_USER_QUERY);
			while (res.next()) {
				User user = extractUser(res);
				usersList.add(user);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return usersList;
	}

	User extractUser(ResultSet res) throws SQLException {
		int userId = res.getInt("userId");
		String name = res.getString("name");
		String username = res.getString("username");
		String password = res.getString("password");
		String email = res.getString("email");
		String phone = res.getString("phone");
		String address = res.getString("address");
		String role = res.getString("role");
		java.sql.Timestamp createdTs = res.getTimestamp("created_date");
		java.sql.Timestamp loginTs = res.getTimestamp("last_login_date");
		java.util.Date createdDate = createdTs != null ? new java.util.Date(createdTs.getTime()) : null;
		java.util.Date lastLoginDate = loginTs != null ? new java.util.Date(loginTs.getTime()) : null;
		String profilePicture = null;
		try {
			profilePicture = res.getString("profile_picture");
		} catch (SQLException ignored) {
			// column may not exist yet
		}
		User user = new User(userId, name, username, password, email, phone, address, role, createdDate, lastLoginDate);
		user.setProfilePicture(profilePicture);
		return user;
	}
}
