-- RetailConnect: 02 Insert Records (all data fictional)
-- Author: Stanley Ucheoma
PRAGMA foreign_keys = ON;

INSERT INTO Customer VALUES
(1,'James','Smith','james@example.com','Male','London','2025-01-02'),
(2,'Sarah','Johnson','sarah@example.com','Female','Manchester','2025-01-03'),
(3,'David','Brown','david@example.com','Male','Birmingham','2025-01-04'),
(4,'Emma','Wilson','emma@example.com','Female','London','2025-01-05'),
(5,'Michael','Taylor','michael@example.com','Male','Leeds','2025-01-06'),
(6,'Olivia','Davies','olivia@example.com','Female','Peterborough','2025-01-07'),
(7,'Daniel','Evans','daniel@example.com','Male','Liverpool','2025-01-08'),
(8,'Sophia','Thomas','sophia@example.com','Female','London','2025-01-09'),
(9,'Matthew','Roberts','matthew@example.com','Male','Bristol','2025-01-10'),
(10,'Amelia','Walker','amelia@example.com','Female','Manchester','2025-01-11'),
(11,'Joshua','White','joshua@example.com','Male','Birmingham','2025-01-12'),
(12,'Isabella','Hall','isabella@example.com','Female','Leeds','2025-01-13'),
(13,'Andrew','Green','andrew@example.com','Male','London','2025-01-14'),
(14,'Mia','Clarke','mia@example.com','Female','Peterborough','2025-01-15'),
(15,'Joseph','Lewis','joseph@example.com','Male','Liverpool','2025-01-16'),
(16,'Charlotte','Young','charlotte@example.com','Female','Bristol','2025-01-17'),
(17,'Samuel','King','samuel@example.com','Male','London','2025-01-18'),
(18,'Grace','Wright','grace@example.com','Female','Manchester','2025-01-19'),
(19,'Benjamin','Scott','benjamin@example.com','Male','Leeds','2025-01-20'),
(20,'Emily','Adams','emily@example.com','Female','Birmingham','2025-01-21');

INSERT INTO Category VALUES
(1,'Electronics','Electronic devices and equipment'),
(2,'Clothing','Fashion and clothing products'),
(3,'Home Appliances','Household electrical appliances'),
(4,'Office Supplies','Office and workplace products'),
(5,'Accessories','Personal and technology accessories');

INSERT INTO Product VALUES
(1,'Laptop',1,850,600,12),
(2,'Smartphone',1,650,420,18),
(3,'Tablet',1,350,220,8),
(4,'Smart TV',1,550,380,5),
(5,'T-Shirt',2,25,10,100),
(6,'Jeans',2,45,22,45),
(7,'Jacket',2,90,48,15),
(8,'Trainers',2,75,40,25),
(9,'Microwave',3,120,75,8),
(10,'Blender',3,65,35,20),
(11,'Air Fryer',3,150,90,6),
(12,'Vacuum Cleaner',3,180,110,10),
(13,'Office Chair',4,140,85,9),
(14,'Desk',4,220,145,4),
(15,'Notebook',4,8,3,150),
(16,'Printer',4,160,100,7),
(17,'Keyboard',5,45,20,60),
(18,'Mouse',5,25,10,80),
(19,'Headphones',5,85,45,30),
(20,'Laptop Bag',5,40,18,35);

INSERT INTO Orders VALUES
(1,1,'2025-02-01','Completed'),
(2,2,'2025-02-03','Completed'),
(3,3,'2025-02-07','Completed'),
(4,4,'2025-02-12','Completed'),
(5,5,'2025-02-18','Cancelled'),
(6,6,'2025-03-02','Completed'),
(7,7,'2025-03-05','Completed'),
(8,8,'2025-03-10','Completed'),
(9,9,'2025-03-14','Completed'),
(10,10,'2025-03-21','Completed'),
(11,11,'2025-04-01','Completed'),
(12,12,'2025-04-06','Completed'),
(13,13,'2025-04-11','Completed'),
(14,14,'2025-04-16','Cancelled'),
(15,15,'2025-04-25','Completed'),
(16,16,'2025-05-03','Completed'),
(17,17,'2025-05-08','Completed'),
(18,18,'2025-05-12','Completed'),
(19,1,'2025-05-19','Completed'),
(20,2,'2025-05-26','Completed'),
(21,4,'2025-06-02','Completed'),
(22,6,'2025-06-07','Completed'),
(23,8,'2025-06-11','Completed'),
(24,10,'2025-06-18','Completed'),
(25,13,'2025-06-25','Completed'),
(26,17,'2025-07-02','Completed'),
(27,1,'2025-07-06','Completed'),
(28,3,'2025-07-12','Completed'),
(29,5,'2025-07-20','Pending'),
(30,9,'2025-07-25','Pending');

INSERT INTO OrderItem VALUES
(1,1,1,1,850,600),(2,1,17,2,45,20),(3,2,2,1,650,420),(4,2,18,2,25,10),
(5,3,5,3,25,10),(6,3,6,2,45,22),(7,4,3,1,350,220),(8,4,19,1,85,45),
(9,5,7,1,90,48),(10,6,9,1,120,75),(11,6,10,2,65,35),(12,7,13,2,140,85),
(13,7,15,5,8,3),(14,8,1,2,850,600),(15,8,17,3,45,20),(16,9,11,1,150,90),
(17,10,8,2,75,40),(18,10,5,4,25,10),(19,11,2,2,650,420),(20,11,19,2,85,45),
(21,12,12,1,180,110),(22,13,14,1,220,145),(23,13,13,1,140,85),(24,14,3,1,350,220),
(25,15,17,4,45,20),(26,15,18,3,25,10),(27,16,10,2,65,35),(28,16,9,1,120,75),
(29,17,1,1,850,600),(30,17,19,2,85,45),(31,18,6,3,45,22),(32,18,8,1,75,40),
(33,19,2,1,650,420),(34,19,17,5,45,20),(35,20,11,2,150,90),(36,21,1,1,850,600),
(37,21,18,2,25,10),(38,22,15,10,8,3),(39,22,17,2,45,20),(40,23,2,1,650,420),
(41,23,19,1,85,45),(42,24,7,2,90,48),(43,25,3,2,350,220),(44,25,17,3,45,20),
(45,26,14,2,220,145),(46,27,1,1,850,600),(47,27,17,4,45,20),(48,28,5,5,25,10),
(49,29,2,1,650,420),(50,30,11,1,150,90);

-- Payments are calculated from order lines. Cancelled orders get no payment;
-- pending orders get a zero amount with Pending status.
INSERT INTO Payment (PaymentID, OrderID, PaymentDate, PaymentMethod, PaymentAmount, PaymentStatus)
SELECT o.OrderID, o.OrderID, o.OrderDate,
       CASE WHEN o.OrderID % 4 = 0 THEN 'PayPal'
            WHEN o.OrderID % 4 = 1 THEN 'Debit Card'
            WHEN o.OrderID % 4 = 2 THEN 'Credit Card'
            ELSE 'Bank Transfer' END,
       CASE WHEN o.OrderStatus = 'Completed' THEN SUM(oi.Quantity * oi.UnitPrice) ELSE 0 END,
       CASE WHEN o.OrderStatus = 'Completed' THEN 'Successful' ELSE 'Pending' END
FROM Orders o
INNER JOIN OrderItem oi ON o.OrderID = oi.OrderID
WHERE o.OrderStatus != 'Cancelled'
GROUP BY o.OrderID, o.OrderDate, o.OrderStatus;
