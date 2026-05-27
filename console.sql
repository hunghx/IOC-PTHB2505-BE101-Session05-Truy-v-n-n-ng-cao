-- Tạo database
-- CREATE DATABASE "IOC-01-session05";

-- Kết nối vào database vừa tạo: psql
-- \c "IOC-01-session05";

-- Tạo schema bt3
CREATE SCHEMA bt3;
set search_path to bt3;

-- Tạo bảng customers
CREATE TABLE bt3.customers (
                               customer_id INT PRIMARY KEY,
                               customer_name VARCHAR(100) NOT NULL,
                               city VARCHAR(50)
);

-- Tạo bảng orders
CREATE TABLE bt3.orders (
                            order_id INT PRIMARY KEY,
                            customer_id INT NOT NULL,
                            order_date DATE NOT NULL,
                            total_price NUMERIC(10,2),
                            FOREIGN KEY (customer_id) REFERENCES bt3.customers(customer_id)
);

-- Tạo bảng order_items
CREATE TABLE bt3.order_items (
                                 item_id INT PRIMARY KEY,
                                 order_id INT NOT NULL,
                                 product_id INT NOT NULL,
                                 quantity INT NOT NULL CHECK (quantity > 0),
                                 price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
                                 FOREIGN KEY (order_id) REFERENCES bt3.orders(order_id)
);


-- Dữ liệu cho bảng customers
INSERT INTO bt3.customers (customer_id, customer_name, city)
VALUES
    (1, 'Nguyễn Văn A', 'Hà Nội'),
    (2, 'Trần Thị B', 'Đà Nẵng'),
    (3, 'Lê Văn C', 'Hồ Chí Minh'),
    (4, 'Phạm Thị D', 'Hà Nội');

-- Dữ liệu cho bảng orders
INSERT INTO bt3.orders (order_id, customer_id, order_date, total_price)
VALUES
    (101, 1, '2024-12-20', 3000),
    (102, 2, '2025-01-05', 1500),
    (103, 1, '2025-02-10', 2500),
    (104, 3, '2025-02-15', 4000),
    (105, 4, '2025-03-01', 800);

-- Dữ liệu cho bảng order_items
INSERT INTO bt3.order_items (item_id, order_id, product_id, quantity, price)
VALUES
    (1, 101, 1, 2, 1500),
    (2, 102, 2, 1, 1500),
    (3, 103, 3, 5, 500),
    (4, 104, 2, 4, 1000);

-- Viết truy vấn hiển thị tổng doanh thu và tổng số đơn hàng của mỗi khách hàng:
-- Chỉ hiển thị khách hàng có tổng doanh thu > 2000
-- Dùng ALIAS: total_revenue và order_count

SELECT c.*, sum(o.total_price) total_revenue, count(o.order_id) order_count
FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING sum(o.total_price) > 2000
;


-- Viết truy vấn con (Subquery) để tìm doanh thu trung bình của tất cả khách hàng
-- Sau đó hiển thị những khách hàng có doanh thu lớn hơn mức trung bình đó\

-- Dùng HAVING + GROUP BY để lọc ra các thành phố có tổng doanh thu cao nhất
SELECT c.city, sum(o.total_price) total_revenue
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
having sum(o.total_price) = (SELECT sum(o.total_price) total_revenue
                             FROM customers c
                                      JOIN orders o ON c.customer_id = o.customer_id
                             GROUP BY c.city
                             order by total_revenue DESC LIMIT 1)
;
-- Sub query

-- (Mở rộng) Hãy dùng INNER JOIN giữa customers, orders, order_items để hiển thị chi tiết:
-- Tên khách hàng, tên thành phố, tổng sản phẩm đã mua, tổng chi tiêu
SELECT  max(total_revenue) FROM (SELECT sum(o.total_price) total_revenue
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city) abc;
-- order by total_revenue DESC LIMIT 1;
