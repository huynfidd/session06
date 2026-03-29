--Lấy danh sách tất cả khách hàng (cũ + mới) không trùng lặp (UNION)
SELECT name, city
FROM OldCustomers
UNION
SELECT name, city
FROM NewCustomers;
--Tìm khách hàng vừa thuộc OldCustomers vừa thuộc NewCustomers (INTERSECT)\
SELECT name, city
FROM OldCustomers
INTERSECT
SELECT name, city
FROM NewCustomers;
--Tính số lượng khách hàng ở từng thành phố
SELECT city, COUNT(*) AS customer_count
FROM (
    SELECT city FROM OldCustomers
    UNION ALL
    SELECT city FROM NewCustomers
) AS combined
GROUP BY city;
--Tìm thành phố có nhiều khách hàng nhất (Subquery + MAX)
SELECT city, COUNT(*) AS customer_count
FROM (
    SELECT city FROM OldCustomers
    UNION ALL
    SELECT city FROM NewCustomers
) AS combined
GROUP BY city
HAVING COUNT(*) = (
    SELECT MAX(city_count) FROM (
        SELECT city, COUNT(*) AS city_count
        FROM (
            SELECT city FROM OldCustomers
            UNION ALL
            SELECT city FROM NewCustomers
        ) AS all_cities
        GROUP BY city
    ) AS sub
);
