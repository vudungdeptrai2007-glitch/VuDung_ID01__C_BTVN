CREATE DATABASE MiniMart;
USE MiniMart;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    address VARCHAR(200),
    customer_type ENUM('Normal','VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('completed','cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price > 0),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901111111', 'Ha Noi', 'VIP'),
('Tran Thi B', '0902222222', 'Hai Phong', 'Normal'),
('Le Van C', '0903333333', 'Da Nang', 'VIP'),
('Pham Thi D', '0904444444', 'Ho Chi Minh', 'Normal'),
('Hoang Van E', '0905555555', 'Can Tho', 'Normal'),
('Do Thi F', '0906666666', 'Hue', 'Normal'),
('Bui Van G', '0907777777', 'Nha Trang', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Sua tuoi', 'Drink', 30000, 50),
('Banh mi', 'Food', 15000, 100),
('My tom', 'Food', 7000, 200),
('Nuoc ngot', 'Drink', 12000, 80),
('Kem danh rang', 'Personal Care', 25000, 40),
('Dau goi', 'Personal Care', 55000, 30),
('Ca phe', 'Drink', 45000, 60),
('Banh quy', 'Food', 22000, 90),
('Xa phong', 'Personal Care', 18000, 0),
('Nuoc suoi', 'Drink', 10000, 150);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-20', 'completed'),
(2, '2026-04-20', 'completed'),
(3, '2026-04-21', 'cancelled'),
(1, '2026-04-22', 'completed'),
(5, '2026-04-23', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 60000),
(1, 2, 3, 45000),
(1, 5, 1, 25000),

(2, 3, 5, 35000),
(2, 4, 2, 24000),

(3, 6, 1, 55000),
(3, 8, 2, 44000),

(4, 1, 5, 150000),
(4, 7, 1, 45000),
(4, 10, 3, 30000),

(5, 2, 4, 60000),
(5, 9, 1, 18000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;

UPDATE customers
SET address = 'Hai Duong'
WHERE id = 2;

UPDATE products
SET price = 35000
WHERE id = 1;

UPDATE orders
SET status = 'cancelled'
WHERE id = 5;

DELETE FROM order_details
WHERE id = 12;

DELETE FROM orders
WHERE id = 3;

DELETE FROM customers
WHERE id = 7;