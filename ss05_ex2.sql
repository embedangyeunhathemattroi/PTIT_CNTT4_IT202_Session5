-- Tạo CSDL
CREATE DATABASE ss05_ex2u;
USE ss05_ex2u;

-- Tạo bảng customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(255),
    email VARCHAR(255),
    city VARCHAR(255),
    status ENUM('active','inactive')
);

-- Thêm dữ liệu (đã fix để có KH active ở Hà Nội)
INSERT INTO customers
VALUES
(1, 'ngoc linh', 'phamngoclinhtq2006@gmail.com', 'TP.HCM', 'active'),
(2, 'ngoc anh', 'phamngocliq2006@gmail.com', 'TP.HN', 'active'),
(3, 'ngoc mi', 'phamngotq2006@gmail.com', 'TP.TQ', 'inactive'),
(4, 'ngoc ha', 'phamha6@gmail.com', 'TP.HN', 'inactive');

-- 1. Lấy danh sách tất cả khách hàng
SELECT * FROM customers;

-- 2. Lấy khách hàng ở TP.HCM
SELECT *
FROM customers
WHERE city = 'TP.HCM';

-- 3. Lấy khách hàng đang hoạt động và ở Hà Nội
SELECT *
FROM customers
WHERE status = 'active'
  AND city = 'TP.HN';

-- 4. Sắp xếp danh sách khách hàng theo tên (A → Z)
SELECT *
FROM customers
ORDER BY full_name ASC;
