create database advanced;
use advanced;
-- Create Products table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

-- Insert data into Products table
INSERT INTO Products VALUES
(1, 'Keyboard', 'Electronics', 1200),
(2, 'Mouse', 'Electronics', 800),
(3, 'Chair', 'Furniture', 2500),
(4, 'Desk', 'Furniture', 5500);

-- Create Sales table
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    ProductID INT,
    Quantity INT,
    SaleDate DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Insert data into Sales table
INSERT INTO Sales VALUES
(1, 1, 4, '2024-01-05'),
(2, 2, 10, '2024-01-06'),
(3, 3, 2, '2024-01-10'),
(4, 4, 1, '2024-01-11');

--  Write a CTE to calculate the total revenue for each product
-- (Revenues = Price × Quantity), and return only products where  revenue > 3000
WITH RevenueCTE AS (
    SELECT
        p.ProductID,
        p.ProductName,
        p.Price * s.Quantity AS Revenue
    FROM Products p
    JOIN Sales s
        ON p.ProductID = s.ProductID
)
SELECT *
FROM RevenueCTE
WHERE Revenue > 3000;



-- Q7. Create a view vw_CategorySummary showing Category, TotalProducts, AveragePrice.

CREATE VIEW vw_CategorySummary AS
SELECT 
    Category,
    COUNT(*) AS TotalProducts,
    AVG(Price) AS AveragePrice
FROM Products
GROUP BY Category;

-- Create an updatable view and update the price of ProductID = 1.
CREATE VIEW vw_ProductUpdate AS
SELECT ProductID, ProductName, Price
FROM Products;


UPDATE vw_ProductUpdate
SET Price = 500
WHERE ProductID = 1;





CREATE TABLE ProductArchive (
    ProductID INT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    DeletedAt DATETIME
);

CREATE TRIGGER trg_AfterDelete_Products ON Products
AFTER DELETE
AS
BEGIN
    INSERT INTO ProductArchive
    SELECT 
        ProductID,
        ProductName,
        Category,
        Price,
        GETDATE()
    FROM deleted;
END;



