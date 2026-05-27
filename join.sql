-- JOIN - Kết hợp : dùng để kết hợp dữ liệu nhiều bảng có quan hệ với nhau

SELECT * FROM customers C
        JOIN products p
            ON c.customerid = p.productid; -- lỗi logic khi ko hiểu join

-- INNER JOIN : Chỉ trả vể dữ liệu chung giữa 2 bảng
SELECT
--     distinct (c.customername),
--     c.*,
--     o.orderid,
--     o.status
    *
FROM customers c
INNER JOIN orders o
ON c.customerid = o.customerid;

-- OUTER JOIN : Trả về tất cả dữ liệu của 1 bảng và dữ liệu chung giữa 2 bảng
-- LEFT - RIGHT - FULL OUTER

SELECT
    *
FROM customers c
          JOIN orders o
                    ON c.customerid = o.customerid
          JOIN orderdetails od
                     ON od.orderid = o.orderid
          JOIN products p
                     ON p.productid = od.productid;

-- Union vs Intersect : hợp nhất và giao nhau
-- SELECT
--     *
-- FROM customers c
--          left JOIN orders o
--                    ON c.customerid = o.customerid
-- UNION
-- SELECT
--     *
-- FROM customers c
--          right JOIN orders o
--                    ON c.customerid = o.customerid;

-- Lưu ý JOIN nhiều bảng :
-- Chỉ lấy  liệu thực sự cần ở SELECT
-- Trùng tên các thuộc tính ở các bảng khác nhau => đặt alias

-- Bài tập truy vấn JOIN, WHERE, ALIAS , ORDER BY
-- Liệt kê các hóa đơn đặt hàng của khách hàng NGUYỄN VĂN A và có trạng thái là COMPLETED, sắp xếp theo ngày đặt hàng giảm dần
SELECT
    o.*, c.customername
FROM orders o
    JOIN customers c
           ON o.customerid = c.customerid
WHERE o.status ILIKE 'COMPLETED' AND c.customername ILIKE 'NGUYEN VAN A'
--                   AND o.orderdate < '2025-02-02'
ORDER BY o.orderdate DESC;
-- Liệt kê các sản phẩm kèm so lượng mua của các đơn hàng ở trạng thái PENDING, sắp xếp theo số lượng giảm dần
SELECT p.productname, od.quantity, o.status
FROM orders o
    JOIN orderdetails od ON o.orderid = od.orderid
    JOIN products p ON od.productid = p.productid
WHERE o.status ILIKE 'PENDING'
ORDER BY od.quantity DESC;
-- Liệt kê thông tin khách hàng, mã hóa đơn, tổng tiền hóa đơn , sắp xếp theo tổng tiền giảm dần
SELECT
    c.*, o.orderid, o.totalamount
FROM customers c
     JOIN orders o ON c.customerid = o.customerid
ORDER BY o.totalamount DESC;
