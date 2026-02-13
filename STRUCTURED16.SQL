-- ==========================================
-- TASK 16 - SALES SYSTEM DATABASE PROJECT
-- ==========================================

-- Step 1: Use Database
USE intern_training_db;

-- ==========================================
-- Step 2: Drop Tables (If Already Exists)
-- ==========================================

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- ==========================================
-- Step 3: Create Customers Table
-- ==========================================

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(100)
);

-- ==========================================
-- Step 4: Create Products Table
-- ==========================================

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- ==========================================
-- Step 5: Create Orders Table
-- ==========================================

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE CASCADE
);

-- ==========================================
-- Step 6: Create Order Items Table
-- ==========================================

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON DELETE CASCADE,
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE CASCADE
);

-- ==========================================
-- Step 7: Insert Customers
-- ==========================================

INSERT INTO customers (customer_name, email, city) VALUES
('Amit Sharma', 'amit1@gmail.com', 'Hyderabad'),
('Neha Reddy', 'neha1@gmail.com', 'Bangalore'),
('Rahul Verma', 'rahul1@gmail.com', 'Mumbai');

-- ==========================================
-- Step 8: Insert Products
-- ==========================================

INSERT INTO products (product_name, price) VALUES
('Laptop', 60000),
('Mobile', 30000),
('Headphones', 2000),
('Keyboard', 1500);

-- ==========================================
-- Step 9: Insert Orders
-- ==========================================

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2026-01-10'),
(2, '2026-01-15'),
(3, '2026-02-05'),
(1, '2026-02-10'),
(2, '2026-03-01');

-- ==========================================
-- Step 10: Insert Order Items
-- ==========================================

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 3, 2),
(2, 2, 1),
(3, 4, 3),
(4, 1, 1),
(5, 3, 4);

-- ==========================================
-- Step 11: Top Selling Products
-- ==========================================

SELECT 
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC;

-- ==========================================
-- Step 12: Monthly Revenue Trends
-- ==========================================

SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(p.price * oi.quantity) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;

-- ==========================================
-- Step 13: Inactive Customers
-- ==========================================

SELECT 
    c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- ==========================================
-- Step 14: High Value Customers
-- ==========================================

SELECT 
    c.customer_name,
    SUM(p.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

-- ==========================================
-- Step 15: Performance Optimization
-- ==========================================

CREATE INDEX idx_orderitems_product ON order_items(product_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
