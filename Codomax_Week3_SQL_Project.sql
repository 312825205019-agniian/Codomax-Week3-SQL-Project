USE codomax_business;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);
SHOW TABLES;
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);
SHOW TABLES;
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);
SHOW TABLES;
INSERT INTO customers
(customer_name, email, city)
VALUES
('Arun Kumar', 'arun@gmail.com', 'Chennai'),
('Priya Sharma', 'priya@gmail.com', 'Bangalore'),
('Rahul Verma', 'rahul@gmail.com', 'Mumbai'),
('Sneha Reddy', 'sneha@gmail.com', 'Hyderabad'),
('Karthik Raj', 'karthik@gmail.com', 'Chennai');
SELECT * FROM customers;
INSERT INTO products
(product_name, category, price, stock)
VALUES
('Laptop', 'Electronics', 55000.00, 10),
('Mobile Phone', 'Electronics', 20000.00, 25),
('Headphones', 'Accessories', 1500.00, 50),
('Keyboard', 'Accessories', 800.00, 30),
('Office Chair', 'Furniture', 4500.00, 15);
SELECT * FROM products;
INSERT INTO orders
(customer_id, product_id, quantity, order_date, status)
VALUES
(1, 1, 1, '2026-12-01', 'Completed'),
(2, 2, 2, '2026-12-02', 'Completed'),
(3, 3, 3, '2026-12-03', 'Completed'),
(4, 4, 2, '2026-12-04', 'Pending'),
(5, 5, 1, '2026-12-05', 'Completed'),
(1, 3, 2, '2026-12-06', 'Completed'),
(2, 5, 1, '2026-12-07', 'Pending');
SELECT * FROM orders;
SELECT * FROM customers;
SELECT customer_name, city
FROM customers;
SELECT *
FROM customers
WHERE city = 'Chennai';
SELECT *
FROM products
ORDER BY price DESC;
SELECT *
FROM products
ORDER BY price ASC;
SELECT *
FROM products
LIMIT 3;
SELECT COUNT(*) AS total_customers
FROM customers;
SELECT SUM(quantity) AS total_quantity
FROM orders;
SELECT AVG(price) AS average_price
FROM products;
SELECT MAX(price) AS highest_price
FROM products;
SELECT MIN(price) AS lowest_price
FROM products;
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;
SELECT product_id,
       SUM(quantity) AS total_quantity
FROM orders
GROUP BY product_id;
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;
SELECT
    orders.order_id,
    customers.customer_name,
    products.product_name,
    orders.quantity,
    products.price,
    orders.status
FROM orders
INNER JOIN customers
    ON orders.customer_id = customers.customer_id
INNER JOIN products
    ON orders.product_id = products.product_id;
SELECT
    SUM(orders.quantity * products.price)
    AS total_revenue
FROM orders
INNER JOIN products
    ON orders.product_id = products.product_id;
    SELECT
    SUM(orders.quantity * products.price)
    AS completed_revenue
FROM orders
INNER JOIN products
    ON orders.product_id = products.product_id
WHERE orders.status = 'Completed';
SELECT
    products.product_name,
    SUM(orders.quantity) AS total_sold
FROM orders
INNER JOIN products
    ON orders.product_id = products.product_id
GROUP BY products.product_name
ORDER BY total_sold DESC;
SELECT
    customers.customer_name,
    SUM(orders.quantity * products.price)
    AS total_spending
FROM orders
INNER JOIN customers
    ON orders.customer_id = customers.customer_id
INNER JOIN products
    ON orders.product_id = products.product_id
GROUP BY customers.customer_name
ORDER BY total_spending DESC;
