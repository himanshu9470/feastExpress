-- SQL schema for onlinefood application

-- Users table
CREATE TABLE `user` (
  `userId` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(255) NOT NULL,
  `username` VARCHAR(100) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL UNIQUE,
  `phone` VARCHAR(50),
  `address` TEXT,
  `role` VARCHAR(50) DEFAULT 'CUSTOMER',
  `created_date` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `last_login_date` DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Restaurants
CREATE TABLE restaurants (
  restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  cuisine_type VARCHAR(100),
  address TEXT,
  phone VARCHAR(50),
  email VARCHAR(255),
  opening_hours VARCHAR(255),
  rating DECIMAL(3,2) DEFAULT 0.0,
  is_active BOOLEAN DEFAULT TRUE,
  image_url VARCHAR(512)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Menu items
CREATE TABLE menu_items (
  item_id INT AUTO_INCREMENT PRIMARY KEY,
  restaurant_id INT NOT NULL,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  category VARCHAR(100),
  price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  is_vegetarian BOOLEAN DEFAULT FALSE,
  is_available BOOLEAN DEFAULT TRUE,
  image_url VARCHAR(512),
  preparation_time INT DEFAULT 0,
  FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Orders
CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  restaurant_id INT NOT NULL,
  total_amount DECIMAL(10,2) DEFAULT 0.00,
  status VARCHAR(50) DEFAULT 'PENDING',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES `user`(userId) ON DELETE CASCADE,
  FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Order items
CREATE TABLE order_items (
  order_item_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  menu_item_id INT NOT NULL,
  quantity INT DEFAULT 1,
  price DECIMAL(10,2) DEFAULT 0.00,
  FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
  FOREIGN KEY (menu_item_id) REFERENCES menu_items(item_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- user_restaurants (owner mapping)
CREATE TABLE user_restaurants (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  restaurant_id INT NOT NULL,
  FOREIGN KEY (user_id) REFERENCES `user`(userId) ON DELETE CASCADE,
  FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Sample data: a restaurant and a menu item
INSERT INTO restaurants (name, description, cuisine_type, address, phone, email, opening_hours, rating)
VALUES ('Demo Diner', 'Sample restaurant for testing', 'Fast Food', '123 Demo Street', '1234567890', 'demo@example.com', '9:00-22:00', 4.5);

INSERT INTO menu_items (restaurant_id, name, description, category, price, is_vegetarian, is_available)
VALUES (1, 'Demo Burger', 'Tasty demo burger', 'Burgers', 5.99, FALSE, TRUE);

-- Sample admin user
INSERT INTO `user` (`name`,`username`,`password`,`email`,`phone`,`address`,`role`)
VALUES ('Admin','admin','admin123','admin@example.com','0000000000','Admin Address','ADMIN');

-- Add profile picture column (run this if you already have the user table)
ALTER TABLE `user` ADD COLUMN `profile_picture` VARCHAR(512) NULL;
