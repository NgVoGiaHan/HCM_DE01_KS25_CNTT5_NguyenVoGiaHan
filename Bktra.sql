CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Product (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(255) NOT NULL,
    Manufacturer VARCHAR(100),
    Price DECIMAL(15, 2) NOT NULL CHECK (Price >= 0),
    StockQuantity INT DEFAULT 0
);

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20),
    Address VARCHAR(255)
);
-- Dùng dấu huyền để máy biết đây là Tên bảng, không phải câu lệnh.
CREATE TABLE `Order` (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(15, 2),
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Order_Detail (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT CHECK (Quantity > 0),
    SalePrice DECIMAL(15, 2),
    FOREIGN KEY (OrderID) REFERENCES `Order`(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

ALTER TABLE `Order` ADD COLUMN Note TEXT;

ALTER TABLE Product CHANGE COLUMN Manufacturer NhaSanXuat VARCHAR(100);

-- DROP TABLE Order_Detail;
-- DROP TABLE `Order`;

INSERT INTO Product (ProductName, NhaSanXuat, Price, StockQuantity) VALUES 
('MacBook Air M2', 'Apple', 28000000, 10),
('iPhone 15 Pro', 'Apple', 25000000, 15),
('Logitech G502', 'Logitech', 1200000, 50),
('Bàn phím AKKO', 'AKKO', 1500000, 20),
('Dell Ultrasharp', 'Dell', 12000000, 5);

INSERT INTO Customer (FullName, Email, Phone, Address) VALUES 
(N'Nguyễn Võ Gia Hân', 'giahan@gmail.com', '0901234567', 'An Giang'),
(N'Hoàng Mai Phương', 'maiphuong@gmail.com', NULL, 'TP.HCM'),
(N'Nguyễn Phương Vy', 'phuongvy@gmail.com', '0911223344', 'Cần Thơ'),
(N'Đoàn Minh Anh', 'minhanh@gmail.com', NULL, 'Đà Nẵng'),
(N'Huỳnh Ánh Hồng', 'anhhong@gmail.com', '0944556677', 'Hà Nội');

INSERT INTO `Order` (OrderDate, TotalAmount, CustomerID) VALUES 
('2026-04-28', 28000000, 1);

INSERT INTO Order_Detail (OrderID, ProductID, Quantity, SalePrice) VALUES 
(1, 1, 1, 28000000);

UPDATE Product 
SET Price = Price * 1.1 
WHERE NhaSanXuat = 'Apple';

DELETE FROM Customer 
WHERE Phone IS NULL;

SELECT * FROM Product 
WHERE Price BETWEEN 10000000 AND 20000000;

SELECT p.ProductName 
FROM Product p
JOIN Order_Detail od ON p.ProductID = od.ProductID
WHERE od.OrderID = 1;

SELECT DISTINCT c.* FROM Customer c
JOIN `Order` o ON c.CustomerID = o.CustomerID
JOIN Order_Detail od ON o.OrderID = od.OrderID
JOIN Product p ON od.ProductID = p.ProductID
WHERE p.ProductName = 'MacBook Air M2';