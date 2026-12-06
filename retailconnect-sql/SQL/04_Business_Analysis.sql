-- RetailConnect: 04 Business Analysis
-- Author: Stanley Ucheoma
-- Revenue and profit use completed orders only. All amounts in GBP.

-- Query 01: Total revenue
SELECT ROUND(SUM(oi.Quantity * oi.UnitPrice), 2) AS TotalRevenue
FROM OrderItem oi
JOIN Orders o ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed';

-- Query 02: Registered customers
SELECT COUNT(*) AS TotalCustomers FROM Customer;

-- Query 03: Completed orders
SELECT COUNT(*) AS CompletedOrders FROM Orders
WHERE OrderStatus = 'Completed';

-- Query 04: Average order value
SELECT ROUND(AVG(OrderTotal), 2) AS AverageOrderValue
FROM (
    SELECT o.OrderID, SUM(oi.Quantity * oi.UnitPrice) AS OrderTotal
    FROM OrderItem oi
    JOIN Orders o ON oi.OrderID = o.OrderID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY o.OrderID
) AS OrderSummary;

-- Query 05: Best-selling products by quantity
SELECT p.ProductName, SUM(oi.Quantity) AS TotalQuantitySold
FROM Product p
JOIN OrderItem oi ON p.ProductID = oi.ProductID
JOIN Orders o ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantitySold DESC
LIMIT 5;

-- Query 06: Highest revenue products
SELECT p.ProductName, SUM(oi.Quantity) AS QuantitySold,
       ROUND(SUM(oi.Quantity * oi.UnitPrice), 2) AS TotalRevenue
FROM Product p
JOIN OrderItem oi ON p.ProductID = oi.ProductID
JOIN Orders o ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalRevenue DESC
LIMIT 5;

-- Query 07: Revenue by category
SELECT c.CategoryName,
       ROUND(SUM(oi.Quantity * oi.UnitPrice), 2) AS CategoryRevenue
FROM Category c
JOIN Product p ON c.CategoryID = p.CategoryID
JOIN OrderItem oi ON p.ProductID = oi.ProductID
JOIN Orders o ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY c.CategoryID, c.CategoryName
ORDER BY CategoryRevenue DESC;

-- Query 08: Top five spending customers
SELECT c.CustomerID, c.FirstName || ' ' || c.LastName AS CustomerName, c.City,
       ROUND(SUM(oi.Quantity * oi.UnitPrice), 2) AS TotalSpent
FROM Customer c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderItem oi ON o.OrderID = oi.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY c.CustomerID, c.FirstName, c.LastName, c.City
ORDER BY TotalSpent DESC
LIMIT 5;

-- Query 09: Revenue by city
SELECT c.City, COUNT(DISTINCT o.OrderID) AS TotalOrders,
       ROUND(SUM(oi.Quantity * oi.UnitPrice), 2) AS CityRevenue
FROM Customer c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderItem oi ON o.OrderID = oi.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY c.City
ORDER BY CityRevenue DESC;

-- Query 10: Monthly revenue trends
SELECT STRFTIME('%Y-%m', o.OrderDate) AS SalesMonth,
       COUNT(DISTINCT o.OrderID) AS TotalOrders,
       ROUND(SUM(oi.Quantity * oi.UnitPrice), 2) AS MonthlyRevenue
FROM OrderItem oi
JOIN Orders o ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY STRFTIME('%Y-%m', o.OrderDate)
ORDER BY SalesMonth;

-- Query 11: Products never purchased
SELECT p.ProductID, p.ProductName, p.StockQuantity
FROM Product p
LEFT JOIN OrderItem oi ON p.ProductID = oi.ProductID
WHERE oi.OrderItemID IS NULL;

-- Query 12: Repeat customers
SELECT c.CustomerID, c.FirstName || ' ' || c.LastName AS CustomerName,
       COUNT(o.OrderID) AS TotalOrders
FROM Customer c
JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus = 'Completed'
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING COUNT(o.OrderID) > 1
ORDER BY TotalOrders DESC;

-- Query 13: Payment methods (successful payments)
SELECT PaymentMethod, COUNT(*) AS NumberOfPayments,
       ROUND(SUM(PaymentAmount), 2) AS TotalPaymentValue
FROM Payment
WHERE PaymentStatus = 'Successful'
GROUP BY PaymentMethod
ORDER BY NumberOfPayments DESC;

-- Query 14: Low stock products
SELECT ProductName, StockQuantity, UnitPrice
FROM Product
WHERE StockQuantity < 10
ORDER BY StockQuantity ASC;

-- Query 15: Total gross profit
SELECT ROUND(SUM(oi.Quantity * (oi.UnitPrice - oi.UnitCost)), 2) AS TotalGrossProfit
FROM OrderItem oi
JOIN Orders o ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed';

-- Query 16: Category profitability
SELECT c.CategoryName,
       ROUND(SUM(oi.Quantity * oi.UnitPrice), 2) AS Revenue,
       ROUND(SUM(oi.Quantity * oi.UnitCost), 2) AS TotalCost,
       ROUND(SUM(oi.Quantity * (oi.UnitPrice - oi.UnitCost)), 2) AS GrossProfit,
       ROUND(100.0 * SUM(oi.Quantity * (oi.UnitPrice - oi.UnitCost))
             / NULLIF(SUM(oi.Quantity * oi.UnitPrice), 0), 2) AS ProfitMarginPercentage
FROM Category c
JOIN Product p ON c.CategoryID = p.CategoryID
JOIN OrderItem oi ON p.ProductID = oi.ProductID
JOIN Orders o ON oi.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY c.CategoryID, c.CategoryName
ORDER BY GrossProfit DESC;

-- Query 17: Cancellation rate
SELECT COUNT(*) AS TotalOrders,
       SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS CancelledOrders,
       ROUND(100.0 * SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS CancellationRate
FROM Orders;

-- Query 18: Customers who never ordered
SELECT c.CustomerID, c.FirstName || ' ' || c.LastName AS CustomerName, c.Email, c.City
FROM Customer c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- ===== Advanced queries =====

-- A1: Category revenue contribution (CTE + window function SUM() OVER ())
WITH CategorySales AS (
    SELECT c.CategoryName, SUM(oi.Quantity * oi.UnitPrice) AS Revenue
    FROM Category c
    JOIN Product p ON c.CategoryID = p.CategoryID
    JOIN OrderItem oi ON p.ProductID = oi.ProductID
    JOIN Orders o ON oi.OrderID = o.OrderID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY c.CategoryID, c.CategoryName
)
SELECT CategoryName, Revenue,
       ROUND(100.0 * Revenue / SUM(Revenue) OVER (), 2) AS RevenueContributionPercentage
FROM CategorySales
ORDER BY Revenue DESC;

-- A2: Monthly revenue growth (CTE + LAG() window function)
WITH MonthlySales AS (
    SELECT STRFTIME('%Y-%m', o.OrderDate) AS SalesMonth,
           SUM(oi.Quantity * oi.UnitPrice) AS Revenue
    FROM OrderItem oi
    JOIN Orders o ON oi.OrderID = o.OrderID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY STRFTIME('%Y-%m', o.OrderDate)
),
RevenueComparison AS (
    SELECT SalesMonth, Revenue,
           LAG(Revenue) OVER (ORDER BY SalesMonth) AS PreviousMonthRevenue
    FROM MonthlySales
)
SELECT SalesMonth, Revenue, PreviousMonthRevenue,
       ROUND(100.0 * (Revenue - PreviousMonthRevenue) / NULLIF(PreviousMonthRevenue, 0), 2) AS MonthlyGrowthPercentage
FROM RevenueComparison
ORDER BY SalesMonth;

-- A3: Customer segmentation (CTE + CASE WHEN + COALESCE)
WITH CustomerSpending AS (
    SELECT c.CustomerID, c.FirstName || ' ' || c.LastName AS CustomerName,
           COALESCE(SUM(CASE WHEN o.OrderStatus = 'Completed'
                             THEN oi.Quantity * oi.UnitPrice ELSE 0 END), 0) AS TotalSpent
    FROM Customer c
    LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
    LEFT JOIN OrderItem oi ON o.OrderID = oi.OrderID
    GROUP BY c.CustomerID, c.FirstName, c.LastName
)
SELECT CustomerName, TotalSpent,
       CASE WHEN TotalSpent >= 1000 THEN 'High Value'
            WHEN TotalSpent >= 500 THEN 'Medium Value'
            WHEN TotalSpent > 0 THEN 'Low Value'
            ELSE 'Non-Purchasing' END AS CustomerSegment
FROM CustomerSpending
ORDER BY TotalSpent DESC;

