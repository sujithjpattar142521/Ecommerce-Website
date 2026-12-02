CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

CREATE TABLE IF NOT EXISTS users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(100) UNIQUE NOT NULL,
 password VARCHAR(255) NOT NULL,
 role VARCHAR(20) DEFAULT 'USER'
);

CREATE TABLE IF NOT EXISTS products (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(150) NOT NULL,
 description TEXT,
 price DECIMAL(10,2) NOT NULL,
 image VARCHAR(255),
 stock INT DEFAULT 0,
 category VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS orders (
 id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT NOT NULL,
 total DECIMAL(10,2) NOT NULL,
 status VARCHAR(50) DEFAULT 'Pending',
 order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(user_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS order_items (
 id INT AUTO_INCREMENT PRIMARY KEY,
 order_id INT NOT NULL,
 product_id INT NOT NULL,
 quantity INT NOT NULL,
 price DECIMAL(10,2) NOT NULL,
 FOREIGN KEY(order_id) REFERENCES orders(id),
 FOREIGN KEY(product_id) REFERENCES products(id)
);

INSERT INTO products(name,description,price,image,stock,category) VALUES
('Gaming Mouse','RGB Gaming Mouse',999,'mouse.jpg',20,'Gaming'),
('Mechanical Keyboard','RGB Mechanical Keyboard',2499,'keyboard.jpg',15,'Gaming'),
('Gaming Headset','Wireless Gaming Headset',1999,'headset.jpg',10,'Gaming'),
('27-inch 4K Gaming Monitor','Ultra HD gaming monitor with a 144Hz refresh rate',18999,'monitor.svg',8,'Gaming'),
('Wireless Gaming Controller','Ergonomic wireless controller with vibration feedback',2499,'controller.svg',18,'Gaming'),
('USB Streaming Microphone','Plug-and-play microphone for streaming and voice chat',3299,'microphone.svg',12,'Accessories'),
('Ergonomic Gaming Chair','Adjustable chair with lumbar support and breathable cushioning',8499,'chair.svg',6,'Furniture');