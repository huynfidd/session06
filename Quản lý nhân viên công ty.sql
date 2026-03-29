--Thêm 6 nhân viên mới
INSERT INTO Employee (full_name, department, salary, hire_date) VALUES
('Nguyen Van An', 'IT', 8000000, '2023-03-15'),
('Tran Thi Binh', 'HR', 7000000, '2022-11-10'),
('Le Van Cuong', 'IT', 9000000, '2023-06-01'),
('Pham Thi Dung', 'Marketing', 6500000, '2023-01-20'),
('Hoang Thi An', 'Finance', 7200000, '2023-08-05'),
('Dang Van Bao', 'IT', 5800000, '2021-09-12');
--Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
UPDATE Employee
SET salary = salary * 1.10
WHERE department = 'IT';
--Xóa nhân viên có mức lương dưới 6,000,000
DELETE FROM Employee
WHERE salary < 6000000;
--Liệt kê các nhân viên có tên chứa chữ “An” (không phân biệt hoa thường)
SELECT *
FROM Employee
WHERE LOWER(full_name) LIKE '%an%';
--Hiển thị các nhân viên có ngày vào làm việc trong khoảng từ '2023-01-01' đến '2023-12-31'
SELECT *
FROM Employee
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';
