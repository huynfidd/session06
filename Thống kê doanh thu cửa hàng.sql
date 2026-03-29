--Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn
SELECT 
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS total_orders,
    AVG(total_amount) AS average_order_value
FROM Orders;
--Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm
SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(total_amount) AS yearly_revenue
FROM Orders
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY order_year;
--Chỉ hiển thị các năm có doanh thu trên 50 triệu (HAVING)
SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(total_amount) AS yearly_revenue
FROM Orders
GROUP BY EXTRACT(YEAR FROM order_date)
HAVING SUM(total_amount) > 50000000
ORDER BY order_year;
--Hiển thị 5 đơn hàng có giá trị cao nhấtSELECT *
FROM Orders
ORDER BY total_amount DESC
LIMIT 5;