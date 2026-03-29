--Tạo bảng Product
CREATE TABLE Product (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10,2),
    stock INT
);
--Thêm 5 sản phẩm bằng INSERT
INSERT INTO Product (name, category, price, stock) VALUES
('Laptop Dell', 'Điện tử', 22000000, 10),
('IPhone 15', 'Điện tử', 33000000, 5),
('Bàn học gỗ', 'Nội thất', 2500000, 15),
('Ghế xoay', 'Nội thất', 1600000, 8),
('Tai nghe Bluetooth', 'Điện tử', 900000, 20);
--Hiển thị danh sách toàn bộ sản phẩm
SELECT * FROM Product;
--Hiển thị 3 sản phẩm có giá cao nhất
SELECT * 
FROM Product
ORDER BY price DESC
LIMIT 3;
--Hiển thị các sản phẩm thuộc danh mục “Điện tử” có giá < 10,000,000
SELECT *
FROM Product
WHERE category = 'Điện tử' AND price < 10000000;
--Sắp xếp sản phẩm theo số lượng tồn kho tăng dần
SELECT *
FROM Product
ORDER BY stock ASC;