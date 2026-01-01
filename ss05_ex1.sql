
CREATE DATABASE ss05_ex1m;
USE ss05_ex1m;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10,2),
    stock INT,
    status ENUM('active','inactive')
);
INSERT INTO products
VALUES
(1, 'vay hoa', 100000, 4, 'active'),
(2, 'ao hoa', 1000000, 10, 'inactive');

-- Lấy toàn bộ sản phẩm trong hệ thống
SELECT * FROM products;

-- Lấy danh sách sản phẩm đang bán
SELECT * 
FROM products 
WHERE status = 'active';

-- Lấy các sản phẩm có giá lớn hơn hoặc bằng 1.000.000
SELECT * 
FROM products 
WHERE price >= 1000000;

-- Hiển thị danh sách sản phẩm đang bán, sắp xếp theo giá tăng dần
SELECT * 
FROM products
WHERE status = 'active'
ORDER BY price ASC;
