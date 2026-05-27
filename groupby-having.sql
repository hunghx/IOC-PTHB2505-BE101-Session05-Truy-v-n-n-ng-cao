-- GROUP BY : NHÓM theo điều kiện
SELECT address, customerid
FROM customers
GROUP BY address, customerid;

SELECT customerid, count(orderid) "count_order"
FROM orders
GROUP BY customerid;

SELECT COUNT(orderid), MIN(totalamount), MAX(totalamount), avg(totalamount), SUm(totalamount)
FROM orders;

SELECT 1,2,'Hồ Xuân Hùng', current_date;

-- Làm việc với nhóm : COUNT , AVG, MIN, MAX, SUM -> trả về 1 dữ liệu tổng hợp của 1 nhóm
-- Tất cả các hàm làm việc trong SQL : cur_date, length , concat, format, upcase, lowcase

-- HAVING : Điều kiện của nhóm  ->> bắt buộc có GROUP BY

-- Lấy tên các khách hàng mua từ 3 hóa đơn trở lên
SELECT c.customername, count(o.orderid) total
FROM customers c
    JOIN orders o ON c.customerid = o.customerid
GROUP BY c.customerid
HAVING count(o.orderid) >=3
order by total desc;

-- SELECT - 5
-- FROM  - 1
-- WHERE - 2
-- GROUP BY - 3
-- HAVING - 4
-- ORDER BY - 6



