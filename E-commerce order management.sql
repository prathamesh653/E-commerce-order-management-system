CREATE DATABASE commerce;
USE commerce;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address TEXT
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date DATE,
    payment_method ENUM('Credit Card', 'Debit Card', 'UPI', 'Cash'),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
INSERT INTO Customers (name, email, phone, address) VALUES
-- ('Alice', 'alice@example.com', '9876543210', 'Bangalore'),
-- ('Bob', 'bob@example.com', '9123456780', 'Mumbai'),
('harish', 'alice.johnson@example.com', '9876543210', 'Bangalore'),
('Bob Smith', 'bob.smith@example.com', '9123456780', 'Mumbai'),
('Charlie Brown', 'charlie.brown@example.com', '9812345678', 'Delhi'),
('David Williams', 'david.williams@example.com', '9898989898', 'Pune'),
('Eva Green', 'eva.green@example.com', '9001234567', 'Hyderabad'),
('Frank Miller', 'frank.miller@example.com', '9778899001', 'Chennai');

INSERT INTO Products (product_name, category, price, stock) VALUES
('Laptop', 'Electronics', 50000, 10),
('Headphones', 'Electronics', 2000, 50),
('Laptop', 'Electronics', 50000, 15),
('Headphones', 'Electronics', 2000, 80),
('Smartphone', 'Electronics', 25000, 30),
('Office Chair', 'Furniture', 7000, 25),
('Desk Lamp', 'Furniture', 1500, 60),
('Running Shoes', 'Sportswear', 4000, 40),
('Wrist Watch', 'Accessories', 8000, 20);

INSERT INTO Orders (customer_id, product_id, order_date, quantity, total_amount) VALUES
(1, 1, '2024-06-10', 1, 50000),
(2, 2, '2024-07-12', 2, 4000),
(1, 1, '2024-06-10', 1, 50000),
(2, 2, '2024-07-12', 2, 4000),
(3, 3, '2024-07-15', 1, 25000),
(1, 4, '2024-08-05', 1, 7000),
(4, 5, '2024-08-07', 3, 4500),
(5, 6, '2024-08-10', 1, 4000),
(2, 7, '2024-09-01', 1, 8000),
(6, 2, '2024-09-05', 4, 8000),
(3, 1, '2024-09-12', 1, 50000),
(4, 3, '2024-09-15', 2, 50000);

INSERT INTO Payments (order_id, payment_date, payment_method, amount) VALUES
(1, '2024-06-10', 'Credit Card', 50000),
(2, '2024-07-12', 'UPI', 4000),
(11, '2024-06-10', 'Credit Card', 50000),
(22, '2024-07-12', 'UPI', 4000),
(3, '2024-07-15', 'Debit Card', 25000),
(4, '2024-08-05', 'Cash', 7000),
(5, '2024-08-07', 'UPI', 4500),
(6, '2024-08-10', 'Credit Card', 4000),
(7, '2024-09-01', 'Debit Card', 8000),
(8, '2024-09-05', 'UPI', 8000),
(9, '2024-09-12', 'Credit Card', 50000),
(10, '2024-09-15', 'Cash', 50000);

SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(o.total_amount) AS total_sales,
    COUNT(o.order_id) AS total_orders
FROM Orders o
JOIN Payments p ON o.order_id = p.order_id
GROUP BY month
ORDER BY month DESC;

SELECT 
    p.product_name,
    SUM(o.quantity) AS total_sold,
    SUM(o.total_amount) AS revenue
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;

DELIMITER $$

CREATE PROCEDURE GetMonthlySales(IN report_year INT, IN report_month INT)
BEGIN
    SELECT 
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(o.total_amount) AS total_sales,
        COUNT(o.order_id) AS total_orders
    FROM Orders o
    JOIN Payments p ON o.order_id = p.order_id
    WHERE YEAR(o.order_date) = report_year
      AND MONTH(o.order_date) = report_month
    GROUP BY month;
END $$

DELIMITER ;

CALL GetMonthlySales(2024, 6);

  SELECT * FROM Orders;


