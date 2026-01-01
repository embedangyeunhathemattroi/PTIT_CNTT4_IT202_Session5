
CREATE DATABASE ss05_ex3;
USE ss05_ex3;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    total_amount DECIMAL(15,2),
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO orders
VALUES
(1, 101, 6000000, '2024-01-10', 'completed'),
(2, 102, 3000000, '2024-01-12', 'pending'),
(3, 103, 8000000, '2024-01-15', 'completed'),
(4, 104, 2000000, '2024-01-18', 'cancelled'),
(5, 105, 9000000, '2024-01-20', 'completed'),
(6, 106, 4000000, '2024-01-22', 'pending');

-- 1. Lấy danh sách đơn hàng đã hoàn thành
SELECT *
FROM orders
WHERE status = 'completed';

-- 2. Lấy các đơn hàng có tổng tiền > 5.000.000
SELECT *
FROM orders
WHERE total_amount > 5000000;

-- 3. Hiển thị 5 đơn hàng mới nhất
SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 5;

-- 4. Hiển thị các đơn hàng đã hoàn thành, sắp xếp theo tổng tiền giảm dần
SELECT *
FROM orders
WHERE status = 'completed'
ORDER BY total_amount DESC;
