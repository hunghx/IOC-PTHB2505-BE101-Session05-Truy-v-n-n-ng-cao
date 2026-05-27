-- create schema session05;
-- chuyển lược đồ trong DB
-- set search_path to session05;


-- Bảng khách hàng
CREATE TABLE Customers (
                           CustomerID SERIAL PRIMARY KEY,
                           CustomerName VARCHAR(100) NOT NULL,
                           Phone VARCHAR(20),
                           Email VARCHAR(100) UNIQUE,
                           Address TEXT
);

-- Bảng sản phẩm
CREATE TABLE Products (
                          ProductID SERIAL PRIMARY KEY,
                          ProductName VARCHAR(100) NOT NULL,
                          UnitPrice NUMERIC(10,2) NOT NULL CHECK (UnitPrice >= 0),
                          StockQuantity INT NOT NULL CHECK (StockQuantity >= 0),
                          Category VARCHAR(50)
);

-- Bảng đơn hàng
CREATE TABLE Orders (
                        OrderID SERIAL PRIMARY KEY,
                        CustomerID INT NOT NULL,
                        OrderDate DATE NOT NULL DEFAULT CURRENT_DATE,
                        TotalAmount NUMERIC(12,2) DEFAULT 0,
                        Status VARCHAR(50) DEFAULT 'Pending',
                        CONSTRAINT fk_customer FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Bảng chi tiết đơn hàng
CREATE TABLE OrderDetails (
                              OrderDetailID SERIAL PRIMARY KEY,
                              OrderID INT NOT NULL,
                              ProductID INT NOT NULL,
                              Quantity INT NOT NULL CHECK (Quantity > 0),
                              UnitPrice NUMERIC(10,2) NOT NULL CHECK (UnitPrice >= 0),
                              CONSTRAINT fk_order FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
                              CONSTRAINT fk_product FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Tạo dữ liệu mẫu
-- Thêm dữ liệu mẫu cho Customers (5 khách hàng)
INSERT INTO Customers (CustomerName, Phone, Email, Address)
VALUES
    ('Nguyen Van A', '0901111111', 'vana@example.com', 'Hà Nội'),
    ('Tran Thi B', '0902222222', 'thib@example.com', 'Hồ Chí Minh'),
    ('Le Van C', '0903333333', 'vanc@example.com', 'Đà Nẵng'),
    ('Pham Thi D', '0904444444', 'thid@example.com', 'Hải Phòng'),
    ('Hoang Van E', '0905555555', 'vane@example.com', 'Cần Thơ');

-- Thêm dữ liệu mẫu cho Products (10 sản phẩm)
INSERT INTO Products (ProductName, UnitPrice, StockQuantity, Category)
VALUES
    ('Laptop Dell XPS 13', 25000000, 10, 'Laptop'),
    ('iPhone 15 Pro', 30000000, 15, 'Smartphone'),
    ('Tai nghe Sony WH-1000XM5', 7000000, 20, 'Phụ kiện'),
    ('Chuột Logitech MX Master 3', 2500000, 30, 'Phụ kiện'),
    ('Bàn phím cơ Keychron K2', 2200000, 25, 'Phụ kiện'),
    ('Màn hình LG UltraFine 4K', 12000000, 12, 'Monitor'),
    ('Samsung Galaxy S24', 28000000, 18, 'Smartphone'),
    ('MacBook Air M2', 27000000, 8, 'Laptop'),
    ('Ổ cứng SSD Samsung 1TB', 3000000, 40, 'Storage'),
    ('Loa JBL Charge 5', 4500000, 22, 'Phụ kiện');

-- Thêm dữ liệu mẫu cho Orders
-- Khách hàng 1 (Nguyen Van A) có 3 hóa đơn trở lên
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, Status)
VALUES
    (1, '2026-05-20', 60000000, 'Completed'),
    (1, '2026-05-21', 35000000, 'Completed'),
    (1, '2026-05-22', 45000000, 'Pending'),
    (2, '2026-05-23', 9000000, 'Completed'),
    (3, '2026-05-24', 32000000, 'Completed');

-- Thêm dữ liệu mẫu cho OrderDetails
-- Mỗi hóa đơn có ít nhất 3 sản phẩm
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice)
VALUES
-- Order 1 (3 sản phẩm)
(1, 1, 1, 25000000),
(1, 4, 2, 2500000),
(1, 9, 3, 3000000),

-- Order 2 (3 sản phẩm)
(2, 2, 1, 30000000),
(2, 5, 2, 2200000),
(2, 10, 1, 4500000),

-- Order 3 (3 sản phẩm)
(3, 8, 1, 27000000),
(3, 3, 1, 7000000),
(3, 6, 1, 12000000),

-- Order 4 (3 sản phẩm)
(4, 3, 1, 7000000),
(4, 4, 1, 2500000),
(4, 5, 1, 2200000),

-- Order 5 (3 sản phẩm)
(5, 7, 1, 28000000),
(5, 9, 1, 3000000),
(5, 10, 1, 4500000);