--Thêm 5 đơn hàng mẫu với tổng tiền khác nhau
INSERT INTO OrderInfo (customer_id, order_date, total, status) VALUES
(1, '2024-10-05', 750000, 'Pending'),
(2, '2024-09-20', 500000, 'Completed'),
(3, '2024-10-15', 300000, 'Shipped'),
(4, '2024-11-01', 1200000, 'Pending'),
(5, '2024-10-25', 650000, 'Processing');
--Truy vấn các đơn hàng có tổng tiền lớn hơn 500,000
SELECT *
FROM OrderInfo
WHERE total > 500000;
--Truy vấn các đơn hàng có ngày đặt trong tháng 10 năm 2024
SELECT *
FROM OrderInfo
WHERE order_date BETWEEN '2024-10-01' AND '2024-10-31';
--Liệt kê các đơn hàng có trạng thái khác “Completed”
SELECT *
FROM OrderInfo
WHERE status <> 'Completed';
--Lấy 2 đơn hàng mới nhất
SELECT *
FROM OrderInfo
ORDER BY order_date DESC
LIMIT 2;