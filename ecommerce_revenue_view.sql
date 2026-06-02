CREATE DATABASE EcommerceRevenueDB;

CREATE SCHEMA IF NOT EXISTS ecommerce;

SET search_path TO ecommerce;


DROP VIEW IF EXISTS v_revenue_above_avg;
DROP VIEW IF EXISTS v_revenue_by_region;

DROP TABLE IF EXISTS order_detail;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer;


CREATE TABLE customer
(
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    region VARCHAR(50)
);


CREATE TABLE orders
(
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customer(customer_id),
    total_amount DECIMAL(10,2),
    order_date DATE,
    status VARCHAR(20)
);


CREATE TABLE product
(
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2),
    category VARCHAR(50)
);


CREATE TABLE order_detail
(
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES product(product_id),
    quantity INT
);

INSERT INTO customer
(
    full_name,
    region
)
VALUES
    ('Nguyễn Văn A', 'Hà Nội'),
    ('Trần Thị B', 'Đà Nẵng'),
    ('Lê Văn C', 'Hồ Chí Minh'),
    ('Phạm Thị D', 'Hà Nội'),
    ('Hoàng Văn E', 'Đà Nẵng'),
    ('Đỗ Văn F', 'Hải Phòng'),
    ('Bùi Thị G', 'Cần Thơ');


INSERT INTO product
(
    name,
    price,
    category
)
VALUES
    ('Laptop Dell', 18000000, 'Electronics'),
    ('IPhone 15', 22000000, 'Electronics'),
    ('Bàn học gỗ', 2500000, 'Furniture'),
    ('Ghế xoay', 1500000, 'Furniture'),
    ('Tai nghe Bluetooth', 900000, 'Accessories');


INSERT INTO orders
(
    customer_id,
    total_amount,
    order_date,
    status
)
VALUES
    (1, 25000000, '2025-01-05', 'Completed'),
    (2, 15000000, '2025-01-10', 'Completed'),
    (3, 32000000, '2025-02-12', 'Completed'),
    (4, 18000000, '2025-02-20', 'Pending'),
    (5, 27000000, '2025-03-01', 'Completed'),
    (6, 9000000,  '2025-03-15', 'Completed'),
    (7, 12000000, '2025-03-22', 'Cancelled'),
    (1, 30000000, '2025-04-02', 'Completed'),
    (3, 45000000, '2025-04-10', 'Completed');


INSERT INTO order_detail
(
    order_id,
    product_id,
    quantity
)
VALUES
    (1, 1, 1),
    (1, 5, 2),
    (2, 3, 2),
    (3, 2, 1),
    (4, 4, 3),
    (5, 1, 1),
    (6, 5, 5),
    (7, 3, 1),
    (8, 2, 1),
    (9, 1, 2);


CREATE VIEW v_revenue_by_region AS
SELECT
    c.region,
    SUM(o.total_amount) AS total_revenue
FROM customer AS c
         JOIN orders AS o
              ON c.customer_id = o.customer_id
GROUP BY c.region;


-- Xem toàn bộ doanh thu theo khu vực

SELECT
    region,
    total_revenue
FROM v_revenue_by_region;


-- Top 3 khu vực có doanh thu cao nhất

SELECT
    region,
    total_revenue
FROM v_revenue_by_region
ORDER BY total_revenue DESC
    LIMIT 3;


CREATE VIEW v_revenue_above_avg AS
SELECT
    region,
    total_revenue
FROM v_revenue_by_region
WHERE total_revenue >
      (
          SELECT
              AVG(total_revenue)
          FROM v_revenue_by_region
      );


-- Xem các khu vực có doanh thu cao hơn trung bình

SELECT
    region,
    total_revenue
FROM v_revenue_above_avg;

