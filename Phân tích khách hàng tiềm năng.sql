--Hiển thị tên khách hàng và tổng tiền đã mua, sắp xếp theo tổng tiền giảm dần
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM Customer c
JOIN Orders o
ON c.id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC;
--Tìm khách hàng có tổng chi tiêu cao nhất (Subquery với MAX)
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM Customer c
JOIN Orders o
ON c.id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total_amount) = (
    SELECT MAX(total_sum) FROM (
        SELECT SUM(o2.total_amount) AS total_sum
        FROM Customer c2
        JOIN Orders o2
        ON c2.id = o2.customer_id
        GROUP BY c2.name
    ) AS sub
);
--Liệt kê khách hàng chưa từng mua hàng (LEFT JOIN + IS NULL)
SELECT c.name
FROM Customer c
LEFT JOIN Orders o
ON c.id = o.customer_id
WHERE o.id IS NULL;
--Hiển thị khách hàng có tổng chi tiêu > trung bình của toàn bộ khách hàng (Subquery trong HAVING)
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM Customer c
JOIN Orders o
ON c.id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total_amount) > (
    SELECT AVG(total_sum) FROM (
        SELECT SUM(o2.total_amount) AS total_sum
        FROM Customer c2
        JOIN Orders o2
        ON c2.id = o2.customer_id
        GROUP BY c2.name
    ) AS sub
);