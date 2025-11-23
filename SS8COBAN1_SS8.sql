CREATE DATABASE MANGAGER;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL 
    );
    SELECT COUNT(*) AS total_products
FROM Products;
SELECT SUM(total_amount) AS total_revenue
FROM Orders;
SELECT AVG(price) AS average_price
FROM Products;
SELECT MAX(total_amount) AS max_order_amount
FROM Orders;
SELECT MIN(total_amount) AS min_order_amount
FROM Orders;
SELECT COUNT(*) AS hanoi_customers_count
FROM Customers
WHERE city = 'Hanoi';
