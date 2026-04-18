-- ==========================================
-- PHASE 1: DATABASE SETUP & MOCK DATA
-- ==========================================

-- Create the Orders table to track customer transactions
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID VARCHAR(20),
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2)
);

-- Insert sample transaction data to establish a relational link
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES 
(101, 'C001', '2023-11-15', 150.50),
(102, 'C002', '2023-11-18', 45.00),
(103, 'C001', '2023-12-01', 200.00),
(104, 'C004', '2023-12-05', 99.99),
(105, 'C005', '2023-12-10', 350.00);

-- ==========================================
-- PHASE 2: EXPLORATORY DATA ANALYSIS (EDA)
-- ==========================================

-- Retrieve a basic view of customer names and their locations
SELECT FirstName, LastName, City
FROM customers;

-- Filter the database for customers residing in a specific city
SELECT *
FROM customers
WHERE City = 'Port Allen';

-- Calculate the total volume of customers in the database
SELECT COUNT(*)
FROM customers;

-- Group customers by city to analyze geographic distribution
SELECT City, COUNT(CustomerID) AS TotalCustomers
FROM customers
GROUP BY City;

-- Identify the 5 most recently onboarded customers
SELECT CustomerID, JoinDate
FROM customers
ORDER BY JoinDate DESC
LIMIT 5;

-- ==========================================
-- PHASE 3: ADVANCED ANALYSIS & JOINS
-- ==========================================

-- Find individual high-value transactions (Orders over $100)
SELECT c.FirstName, c.LastName, o.TotalAmount
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount > 100; 

-- Identify VIP Customers (Total lifetime spend exceeding $200)
SELECT c.FirstName, c.LastName, SUM(o.TotalAmount) AS TotalLifetimeSpend
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.FirstName, c.LastName
HAVING SUM(o.TotalAmount) > 200;