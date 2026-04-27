CREATE DATABASE BookWorm;
USE BookWorm;
CREATE TABLE authors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);
CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    FOREIGN KEY (author_id) REFERENCES authors(id)
);
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATE
); 

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mắt biếc', 'Văn học', 1, 85000, 1990),
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 90000, 2008),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 95000, 2010),
('Án mạng trên chuyến tàu tốc hành phương Đông', 'Trinh thám', 2, 120000, 1934),
('Vụ án bí ẩn ở Styles', 'Trinh thám', 2, 110000, 1920),
('Cái chết trên sông Nile', 'Trinh thám', 2, 130000, 1937),
('Đắc nhân tâm', 'Kỹ năng', 3, 100000, 1936),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 3, 105000, 1948);

INSERT INTO customers (full_name, email, phone) VALUES
('Trần Văn A', 'vana@example.com', '0900000001'),
('Nguyễn Thị B', 'thib@gmail.com', '0900000002'),
('Lê Văn C', 'vanc@example.com', '0900000003'),
('Phạm Thị D', 'thid@example.com', '0900000004');

INSERT INTO customers (full_name, email, phone) VALUES
('Nguyễn Văn F', 'vana@example.com', '0900000006');

-- Error Code: 1062. Duplicate entry 'vana@example.com' for key 'customers.email'
-- Câu lệnh trên sẽ bị lỗi vì email 'vana@example.com' đã tồn tại trước đó.
-- Trong bảng customers, cột email được thiết lập ràng buộc UNIQUE.
-- Do đó, hệ thống không cho phép thêm 2 bản ghi có cùng email.
-- Điều này giúp đảm bảo tính toàn vẹn dữ liệu và tránh trùng lặp thông tin khách hàng.

SELECT book_name, price
FROM books
WHERE category = 'Trinh thám'
AND price < 100000;

SELECT *
FROM customers
WHERE email LIKE '%@gmail.com';

SELECT book_name, price
FROM books
ORDER BY price DESC
LIMIT 3;

UPDATE books
SET price = price * 0.9
WHERE publish_year < 2020;