-- ==========================================
-- PR.1 DATA DIGGER - SQL PROJECT
-- ==========================================

-- 1. CUSTOMERS TABLE

CREATE TABLE Customers (
    Customers_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(200)
);

INSERT INTO Customers
(Customers_ID, Name, Email, Address)
VALUES
(101, 'Alice', 'Alice@gmail.com', 'Ahmedabad'),
(102, 'David', 'david@gmail.com', 'Vadodara'),
(103, 'Avik', 'avik@gmail.com', 'Surat'),
(104, 'Priya', 'priya@gmail.com', 'Rajkot'),
(105, 'Rahul', 'rahul@gmail.com', 'Mumbai');

-- Display Customers
SELECT * FROM Customers;

-- Update Customer
UPDATE Customers
SET Address = 'Gandhinagar'
WHERE Customers_ID = 105;

-- Retrieve Specific Customer
SELECT *
FROM Customers
WHERE Customers_ID = 101;

-- Retrieve Customer by name
SELECT *
FROM Customers
WHERE Name = 'Alice';


-- ==========================================
-- 2. ORDERS TABLE
-- ==========================================

CREATE TABLE Orders (
    Orders_ID INT PRIMARY KEY,
    Customers_ID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),

    CONSTRAINT fk_orders_customers
    FOREIGN KEY (Customers_ID)
    REFERENCES Customers(Customers_ID)
);

INSERT INTO Orders
(Orders_ID, Customers_ID, OrderDate, TotalAmount)
VALUES
(1, 101, '2026-02-15', 45000),
(2, 102, '2026-03-10', 29000),
(3, 103, '2026-05-25', 35000),
(4, 104, '2026-08-11', 22000),
(5, 105, '2026-09-20', 60000);

-- Display Orders
SELECT * FROM Orders;

-- Update Order Amount
UPDATE Orders
SET TotalAmount = 50000
WHERE Orders_ID = 2;

-- Retrieve Customer's Orders
SELECT *
FROM Orders
WHERE Customers_ID = 101;

-- Retrieve Recent 30 Days Orders
SELECT *
FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
AND OrderDate <= CURDATE();

-- Highest, Lowest and Average Order Amount
SELECT
    MAX(TotalAmount) AS Highest_OrderAmount,
    MIN(TotalAmount) AS Lowest_OrderAmount,
    AVG(TotalAmount) AS Average_OrderAmount
FROM Orders;


-- ==========================================
-- 3. PRODUCTS TABLE
-- ==========================================

CREATE TABLE Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

INSERT INTO Products
(Product_ID, Product_Name, Price, Stock)
VALUES
(101, 'Laptop', 50000, 10),
(102, 'Mouse', 500, 50),
(103, 'Keyboard', 1000, 25),
(104, 'Headphone', 2000, 50),
(105, 'Smartphone', 25000, 0);

-- Display Products
SELECT * FROM Products;

-- Sort Products by Price
SELECT *
FROM Products
ORDER BY Price DESC;

-- Update Product Price
UPDATE Products
SET Price = 2000
WHERE Product_ID = 102;

-- Products Between 500 and 2000
SELECT *
FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- Highest and Lowest Product Price
SELECT
    MAX(Price) AS Highest_Product_Price,
    MIN(Price) AS Lowest_Product_Price
FROM Products;


-- ==========================================
-- 4. ORDERDETAILS TABLE
-- ==========================================

CREATE TABLE OrderDetails (
    OrderDetail_ID INT PRIMARY KEY,
    Orders_ID INT,
    Product_ID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),

    CONSTRAINT fk_orderdetails_orders
    FOREIGN KEY (Orders_ID)
    REFERENCES Orders(Orders_ID),

    CONSTRAINT fk_orderdetails_products
    FOREIGN KEY (Product_ID)
    REFERENCES Products(Product_ID)
);

INSERT INTO OrderDetails
(OrderDetail_ID, Orders_ID, Product_ID, Quantity, SubTotal)
VALUES
(1, 1, 101, 3, 150000),
(2, 2, 102, 2, 4000),
(3, 3, 103, 5, 5000),
(4, 4, 104, 1, 2000);

-- Display Order Details
SELECT * FROM OrderDetails;

-- Retrieve Specific Order Details
SELECT *
FROM OrderDetails
WHERE Orders_ID = 1;

-- Calculate Total Revenue
SELECT
    SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;

-- Top 3 Best Selling Products
SELECT
    Product_ID,
    SUM(Quantity) AS Total_Quantity_Sold
FROM OrderDetails
GROUP BY Product_ID
ORDER BY Total_Quantity_Sold DESC
LIMIT 3;

-- Count Orders for Product 101
SELECT
    COUNT(*) AS Total_Count
FROM OrderDetails
WHERE Product_ID = 101;

-- Customers with their Orders

SELECT
    Customers.Name,
    Orders.Orders_ID,
    Orders.OrderDate,
    Orders.TotalAmount
FROM Customers
INNER JOIN Orders
ON Customers.Customers_ID = Orders.Customers_ID;

-- Products with Order Details

SELECT
    Products.Product_Name,
    OrderDetails.Quantity,
    OrderDetails.SubTotal
FROM Products
INNER JOIN OrderDetails
ON Products.Product_ID = OrderDetails.Product_ID;

SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM OrderDetails;