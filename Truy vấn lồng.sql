-- Truy ván lồng - ko đc ưu tiên về hiệu năng
-- SELECT trả về cái gì ?
-- 1. Bảng
-- 2. 1 cột
-- 3. 1 giá trị

-- SELECT  (1 giá trị)
-- FROM (1 bảng)
-- WHERE (cột | gia trị)
-- GROUP BY
-- HAVING (cột | gia trị)
-- ORDER BY

SELECT *
FROM (SELECT customerid, customername from customers) c
JOIN orders o ON c.customerid = o.customerid
;

-- Lấy tất cả khách hàng chưa từng mua hàng
explain analyze
select *
from customers
where customerid not IN (SELECT c.customerid
                         FROM customers c
                                  JOIN orders o ON c.customerid = o.customerid
);

explain  analyze
SELECT c.customerid
FROM customers c
         LEFT JOIN orders o ON c.customerid = o.customerid
WHERE o.orderid IS NULL
;

-- Tím ra các sản phẩm đc bán ra nhiều nhất từ trước đến nay
-- Sub Query :
-- 1 tìm ra sô lượng bán ra nhiều nhất theo sản phẩm
-- 2 tìm ra những sản phẩm có số lượng bán ra là  = số lượng vừa tìm đc
