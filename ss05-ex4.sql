-- Tạo CSDL
CREATE DATABASE ss05_ex5s;
USE ss05_ex5s;

-- Tạo bảng products (có cột sold_quantity)
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10,2),
    stock INT,
    sold_quantity INT,
    status ENUM('active','inactive')
);

-- Thêm dữ liệu mẫu
INSERT INTO products
VALUES
(1, 'vay hoa', 100000, 50, 120, 'active'),
(2, 'ao hoa', 1000000, 30, 90, 'active'),
(3, 'quan jean', 1500000, 40, 200, 'active'),
(4, 'ao so mi', 800000, 20, 60, 'active'),
(5, 'chan vay', 700000, 25, 110, 'active'),
(6, 'ao khoac', 1800000, 15, 75, 'inactive'),
(7, 'dam da hoi', 1900000, 10, 95, 'active'),
(8, 'ao thun', 300000, 100, 300, 'active'),
(9, 'quan short', 500000, 60, 180, 'active'),
(10, 'ao len', 1200000, 35, 85, 'inactive'),
(11, 'dam maxi', 1700000, 20, 140, 'active'),
(12, 'ao vest', 2000000, 8, 50, 'inactive');

-- 1. Lấy 10 sản phẩm bán chạy nhất
SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 10;

-- 2. Lấy 5 sản phẩm bán chạy tiếp theo (bỏ qua 10 sản phẩm đầu)
SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 5 OFFSET 10;

-- 3. Hiển thị danh sách sản phẩm giá < 2.000.000
-- sắp xếp theo số lượng bán giảm dần
SELECT *
FROM products
WHERE price < 2000000
ORDER BY sold_quantity DESC;
