-- RetailConnect: 01 Create Tables
-- Author: Stanley Ucheoma
PRAGMA foreign_keys = ON;

CREATE TABLE Customer (
    CustomerID INTEGER PRIMARY KEY,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    Email TEXT UNIQUE NOT NULL,
    Gender TEXT,
    City TEXT NOT NULL,
    RegistrationDate TEXT NOT NULL
);

CREATE TABLE Category (
    CategoryID INTEGER PRIMARY KEY,
    CategoryName TEXT UNIQUE NOT NULL,
    Description TEXT
);

CREATE TABLE Product (
    ProductID INTEGER PRIMARY KEY,
    ProductName TEXT NOT NULL,
    CategoryID INTEGER NOT NULL,
    UnitPrice REAL NOT NULL CHECK (UnitPrice > 0),
    CostPrice REAL NOT NULL CHECK (CostPrice >= 0),
    StockQuantity INTEGER NOT NULL CHECK (StockQuantity >= 0),
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY,
    CustomerID INTEGER NOT NULL,
    OrderDate TEXT NOT NULL,
    OrderStatus TEXT NOT NULL CHECK (OrderStatus IN ('Completed','Pending','Cancelled')),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE OrderItem (
    OrderItemID INTEGER PRIMARY KEY,
    OrderID INTEGER NOT NULL,
    ProductID INTEGER NOT NULL,
    Quantity INTEGER NOT NULL CHECK (Quantity > 0),
    UnitPrice REAL NOT NULL CHECK (UnitPrice > 0),
    UnitCost REAL NOT NULL CHECK (UnitCost >= 0),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID),
    UNIQUE (OrderID, ProductID)
);

CREATE TABLE Payment (
    PaymentID INTEGER PRIMARY KEY,
    OrderID INTEGER UNIQUE NOT NULL,
    PaymentDate TEXT NOT NULL,
    PaymentMethod TEXT NOT NULL CHECK (PaymentMethod IN ('Debit Card','Credit Card','PayPal','Bank Transfer')),
    PaymentAmount REAL NOT NULL CHECK (PaymentAmount >= 0),
    PaymentStatus TEXT NOT NULL CHECK (PaymentStatus IN ('Successful','Pending','Failed')),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
