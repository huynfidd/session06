--Thêm ít nhất 6 khóa học vào bảng
INSERT INTO Course (title, instructor, price, duration) VALUES
('SQL for Beginners', 'Nguyen Van An', 800000, 25),
('Advanced SQL', 'Tran Thi Binh', 1200000, 40),
('Python Basics', 'Le Van Cuong', 600000, 20),
('Data Science with Python', 'Pham Thi Dung', 1800000, 45),
('Demo Course: HTML & CSS', 'Hoang Thi An', 400000, 10),
('Full Stack Web Development', 'Dang Van Bao', 2000000, 50);
--Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
UPDATE Course
SET price = price * 1.15
WHERE duration > 30;
--Xóa khóa học có tên chứa từ khóa “Demo”
DELETE FROM Course
WHERE title LIKE '%Demo%';
--Hiển thị các khóa học có tên chứa từ “SQL” (không phân biệt hoa thường)
SELECT *
FROM Course
WHERE LOWER(title) LIKE '%sql%';
--Lấy 3 khóa học có giá nằm giữa 500,000 và 2,000,000, sắp xếp theo giá giảm dần
SELECT *
FROM Course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;