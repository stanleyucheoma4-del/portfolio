-- RetailConnect: 03 Data Validation
-- Author: Stanley Ucheoma
PRAGMA foreign_keys = ON;

-- Record counts
-- Expected 20, 5, 20, 30, 50, 28 (153 in total).
SELECT 'Customer' AS TableName, COUNT(*) AS TotalRecords FROM Customer
UNION ALL SELECT 'Category', COUNT(*) FROM Category
UNION ALL SELECT 'Product', COUNT(*) FROM Product
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'OrderItem', COUNT(*) FROM OrderItem
UNION ALL SELECT 'Payment', COUNT(*) FROM Payment;

-- Duplicate emails
-- Expected: no rows.
SELECT Email, COUNT(*) AS DuplicateCount
FROM Customer GROUP BY Email HAVING COUNT(*) > 1;

-- Foreign key integrity
-- Expected: no rows.
PRAGMA foreign_key_check;

-- Database integrity
-- Expected: ok.
PRAGMA integrity_check;

-- Invalid product values
-- Expected: no rows.
SELECT * FROM Product
WHERE UnitPrice <= 0 OR CostPrice < 0 OR StockQuantity < 0;

-- Order totals match payments
-- Expected: no rows.
SELECT o.OrderID, SUM(oi.Quantity * oi.UnitPrice) AS OrderTotal, p.PaymentAmount
FROM Orders o JOIN OrderItem oi ON o.OrderID = oi.OrderID
LEFT JOIN Payment p ON o.OrderID = p.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY o.OrderID, p.PaymentAmount
HAVING p.PaymentAmount IS NULL
    OR ABS(SUM(oi.Quantity * oi.UnitPrice) - p.PaymentAmount) > 0.01;

-- Constraint tests: run each separately. Each one MUST fail.
-- Expected failure: Duplicate email
-- INSERT INTO Customer VALUES (21,'Test','Customer','james@example.com','Male','London','2025-08-01');

-- Expected failure: Missing customer (foreign key)
-- INSERT INTO Orders VALUES (31,999,'2025-08-01','Completed');

-- Expected failure: Negative selling price
-- INSERT INTO Product VALUES (21,'Test Product',1,-50,20,10);

