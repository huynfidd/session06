--Thêm 7 khách hàng (1 người không có email)
INSERT INTO Customer (name, email, phone, points) VALUES
('Nguyen Van An', 'an.nguyen@example.com', '0901111111', 1200),
('Tran Thi Binh', 'binh.tran@example.com', '0902222222', 1500),
('Le Van Cuong', NULL, '0903333333', 800),
('Pham Thi Dung', 'dung.pham@example.com', '0904444444', 2000),
('Hoang Thi An', 'an.hoang@example.com', '0905555555', 1800),
('Dang Van Bao', 'bao.dang@example.com', '0906666666', 2200),
('Nguyen Van An', 'an2.nguyen@example.com', '0907777777', 900);
//Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
SELECT DISTINCT name
FROM Customer;
--Tìm các khách hàng chưa có email (IS NULL)
SELECT *
FROM Customer
WHERE email IS NULL;
--Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất
SELECT *
FROM Customer
ORDER BY points DESC
LIMIT 3 OFFSET 1;
--Sắp xếp danh sách khách hàng theo tên giảm dần
SELECT *
FROM Customer
ORDER BY name DESC;