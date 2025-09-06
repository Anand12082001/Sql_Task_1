-- Create database
CREATE DATABASE ecommerce;

-- Use database
USE ecommerce;

-- Create customers table
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address VARCHAR(255)
);

-- Create products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description VARCHAR(255)
);

-- Create orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
-- Insert customers
INSERT INTO customers (name, email, address) VALUES
('Alice Johnson', 'alice@example.com', '123 Main St'),
('Bob Smith', 'bob@example.com', '456 Oak Ave'),
('Charlie Brown', 'charlie@example.com', '789 Pine Rd');

-- Insert products
INSERT INTO products (name, price, description) VALUES
('Product A', 50.00, 'High quality item A'),
('Product B', 75.00, 'Popular item B'),
('Product C', 40.00, 'Affordable item C'),
('Product D', 120.00, 'Premium item D'),
('Product E', 200.00, 'Luxury item E');

-- Insert orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-08-15', 150.00),
(2, '2025-08-25', 200.00),
(3, '2025-09-01', 90.00),
(1, '2025-09-02', 250.00);

-- 1️. Retrieve all customers who have placed an order in the last 30 days
-- Customers with recent orders
SELECT DISTINCT c.name, c.email
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;


-- 2.Get the total amount of all orders placed by each customer
-- Total spend per customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name;

--3. Get the total amount of all orders placed by each customer
-- Total spend per customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name;

-- 4️. Add a new column discount to the products table
-- Add discount column
ALTER TABLE products
ADD COLUMN discount DECIMAL(5,2) DEFAULT 0;

-- 5.Retrieve the top 3 products with the highest price
-- Top 3 expensive products
SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 3;


-- 6️ .Get the names of customers who have ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

-- 7.Join the orders and customers tables to retrieve the customer's name and order date
-- Orders with customer details
SELECT c.name, o.order_date, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- 
-- 8.Retrieve the orders with a total amount greater than 150.00
-- Orders > 150
SELECT id, customer_id, order_date, total_amount
FROM orders
WHERE total_amount > 150.00;

-- 9️. Normalize: Create order_items table
-- New order_items table for normalization
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT DEFAULT 1,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insert some sample order items
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 2, 50.00),   -- 2 x Product A
(2, 2, 1, 75.00),   -- 1 x Product B
(2, 3, 1, 45.00),   -- 1 x Product C
(3, 4, 1, 120.00),  -- 1 x Product D
(4, 5, 1, 200.00);  -- 1 x Product E


-- 10.Retrieve the average total of all orders
-- Average order value
SELECT AVG(total_amount) AS average_order_total
FROM orders;
