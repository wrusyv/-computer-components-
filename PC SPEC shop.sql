

DROP TABLE IF EXISTS order_items, orders, customers, components, categories, manufacturers CASCADE;



CREATE TABLE manufacturers (
    manufacturer_id INTEGER PRIMARY KEY,
    name            VARCHAR(50) NOT NULL UNIQUE,
    country         VARCHAR(50) NOT NULL
);

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name        VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE components (
    component_id    INTEGER PRIMARY KEY,
    name            VARCHAR(100) NOT NULL,
    category_id     INTEGER NOT NULL REFERENCES categories(category_id),
    manufacturer_id INTEGER NOT NULL REFERENCES manufacturers(manufacturer_id),
    price           NUMERIC(8,2) NOT NULL CHECK (price > 0),
    release_year    INTEGER NOT NULL,
    stock           INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    full_name   VARCHAR(80) NOT NULL,
    city        VARCHAR(50) NOT NULL
);

CREATE TABLE orders (
    order_id    INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date  DATE NOT NULL
);

CREATE TABLE order_items (
    order_id     INTEGER NOT NULL REFERENCES orders(order_id),
    component_id INTEGER NOT NULL REFERENCES components(component_id),
    quantity     INTEGER NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, component_id)
);



INSERT INTO manufacturers VALUES
(1,'Intel','USA'),
(2,'AMD','USA'),
(3,'NVIDIA','USA'),
(4,'ASUS','Taiwan'),
(5,'MSI','Taiwan'),
(6,'Samsung','South Korea'),
(7,'Kingston','USA'),
(8,'Corsair','USA'),
(9,'Seagate','USA'),
(10,'Western Digital','USA');

INSERT INTO categories VALUES
(1,'CPU'),(2,'GPU'),(3,'Motherboard'),(4,'RAM'),(5,'SSD'),(6,'HDD'),(7,'PSU');

INSERT INTO components VALUES
(1,'Core i5-13400F',1,1,190,2023,40),
(2,'Core i7-13700K',1,1,380,2022,25),
(3,'Core i9-14900K',1,1,560,2023,10),
(4,'Ryzen 5 7600',1,2,210,2022,35),
(5,'Ryzen 7 7800X3D',1,2,400,2023,18),
(6,'Ryzen 9 7950X',1,2,520,2022,8),
(7,'GeForce RTX 4060',2,3,300,2023,30),
(8,'GeForce RTX 4070 Super',2,3,600,2024,15),
(9,'GeForce RTX 4090',2,3,1750,2022,4),
(10,'Radeon RX 7800 XT',2,2,500,2023,12),
(11,'ROG Strix B650-A',3,4,280,2022,14),
(12,'TUF Gaming Z790-Plus',3,4,260,2022,16),
(13,'MAG B760 Tomahawk',3,5,200,2023,20),
(14,'MPG X670E Carbon',3,5,480,2022,6),
(15,'Vengeance DDR5 32GB 6000',4,8,120,2023,50),
(16,'Fury Beast DDR5 16GB 5600',4,7,65,2022,60),
(17,'Vengeance LPX DDR4 16GB 3200',4,8,45,2020,70),
(18,'Fury Renegade DDR5 32GB 6400',4,7,140,2023,22),
(19,'980 Pro 1TB',5,6,100,2020,45),
(20,'990 Pro 2TB',5,6,180,2023,28),
(21,'KC3000 1TB',5,7,85,2021,40),
(22,'WD Black SN850X 1TB',5,10,95,2022,33),
(23,'Barracuda 2TB',6,9,55,2019,55),
(24,'IronWolf 4TB',6,9,95,2020,20),
(25,'WD Blue 1TB',6,10,42,2018,0),
(26,'RM850x',7,8,140,2021,25),
(27,'RM1000x',7,8,190,2021,12),
(28,'ROG Thor 1200W',7,4,350,2022,5),
(29,'ROG Strix RTX 4070 Ti',2,4,850,2023,7),
(30,'Ventus RTX 4060 Ti',2,5,400,2023,18);

INSERT INTO customers VALUES
(1,'Aidar Nurlanov','Almaty'),
(2,'Dana Seitova','Astana'),
(3,'Timur Kassymov','Almaty'),
(4,'Aigerim Bekova','Shymkent'),
(5,'Ruslan Omarov','Karaganda'),
(6,'Madina Sarsen','Almaty'),
(7,'Yerlan Abdrakhmanov','Aktobe'),
(8,'Alina Petrova','Astana'),
(9,'Nurzhan Tleu','Shymkent'),
(10,'Sofia Ivanova','Almaty'),
(11,'Daniyar Zhakupov','Karaganda'); 

INSERT INTO orders VALUES
(1,1,'2025-01-12'),(2,2,'2025-01-20'),(3,3,'2025-02-03'),(4,1,'2025-02-14'),
(5,4,'2025-02-28'),(6,5,'2025-03-09'),(7,2,'2025-03-15'),(8,6,'2025-04-02'),
(9,7,'2025-04-18'),(10,3,'2025-05-05'),(11,8,'2025-05-21'),(12,9,'2025-06-10'),
(13,1,'2025-06-25'),(14,10,'2025-07-07'),(15,4,'2025-07-19'),(16,5,'2025-08-01'),
(17,6,'2025-08-23'),(18,2,'2025-09-12'),(19,7,'2025-10-04'),(20,3,'2025-10-30');

INSERT INTO order_items VALUES
(1,1,1),(1,13,1),(1,16,2),(1,21,1),
(2,5,1),(2,11,1),(2,15,1),(2,22,1),
(3,7,1),(3,23,1),
(4,26,1),(4,19,1),
(5,3,1),(5,12,1),(5,18,1),(5,20,1),
(6,4,1),(6,11,1),(6,16,2),
(7,9,1),(7,28,1),
(8,10,1),(8,5,1),
(9,23,2),(9,24,1),(9,25,1),
(10,8,1),(10,27,1),
(11,2,1),(11,12,1),(11,15,1),
(12,30,1),(12,21,1),
(13,29,1),(13,26,1),
(14,6,1),(14,14,1),(14,18,2),(14,20,1),
(15,7,1),(15,1,1),
(16,22,2),(16,19,1),
(17,8,1),(17,15,2),
(18,10,1),(18,26,1),
(19,4,1),(19,13,1),(19,16,1),
(20,9,1),(20,27,1),(20,20,1);

select * from manufacturers

select * from components

select * from categories

select * from customers

select * from orders

select * from order_items


SELECT 'components' AS tbl, COUNT(*) FROM components
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items;


DROP TABLE IF EXISTS reviews;
CREATE TABLE reviews (
    review_id    INTEGER PRIMARY KEY,
    component_id INTEGER NOT NULL REFERENCES components(component_id),
    customer_id  INTEGER NOT NULL REFERENCES customers(customer_id),
    rating       INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_date  DATE NOT NULL
);


INSERT INTO reviews VALUES
(1, 1, 1, 5, '2025-02-01'),
(2, 5, 2, 5, '2025-02-10'),
(3, 7, 3, 4, '2025-03-01'),
(4, 9, 3, 5, '2025-11-10'),
(5, 8, 6, 4, '2025-09-05'),
(6, 26, 1, 3, '2025-03-05'),
(7, 15, 8, 4, '2025-06-15');

-- ROLLBACK,

BEGIN;

UPDATE components
SET price = ROUND(price * 1.05, 2)
WHERE category_id = (SELECT category_id FROM categories WHERE name = 'GPU');


UPDATE components
SET stock = stock + 20
WHERE stock = 0;


DELETE FROM components
WHERE component_id NOT IN (SELECT component_id FROM order_items);

DELETE FROM reviews WHERE rating <= 3;

ROLLBACK;  -- cancel





SELECT name, price, release_year
FROM components
WHERE category_id = 1 AND price < 450 AND release_year >= 2023
ORDER BY price DESC;


SELECT name, price
FROM components
WHERE (name LIKE 'ROG%' OR name LIKE 'TUF%')
  AND price BETWEEN 200 AND 900
ORDER BY name;


SELECT DISTINCT country
FROM manufacturers
ORDER BY country;


SELECT DISTINCT c.city
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
ORDER BY c.city;


SELECT COUNT(*)            AS total_components,
       MIN(price)          AS min_price,
       MAX(price)          AS max_price,
       ROUND(AVG(price),2) AS avg_price,
       SUM(stock)          AS total_stock
FROM components;


SELECT SUM(price * stock) AS warehouse_value
FROM components;




SELECT cat.name AS category,
       COUNT(*) AS items,
       ROUND(AVG(c.price),2) AS avg_price
FROM components c
JOIN categories cat ON cat.category_id = c.category_id
GROUP BY cat.name
ORDER BY avg_price DESC;

SELECT m.name AS manufacturer, COUNT(*) AS items
FROM components c
JOIN manufacturers m ON m.manufacturer_id = c.manufacturer_id
GROUP BY m.name
HAVING COUNT(*) > 3
ORDER BY items DESC;

SELECT o.order_id,
       o.order_date,
       cu.full_name,
       c.name AS component,
       oi.quantity,
       oi.quantity * c.price AS line_total
FROM order_items oi
JOIN orders o      ON o.order_id = oi.order_id
JOIN customers cu  ON cu.customer_id = o.customer_id
JOIN components c  ON c.component_id = oi.component_id
ORDER BY o.order_date, o.order_id;


SELECT cu.full_name,
       SUM(oi.quantity * c.price) AS total_spent
FROM customers cu
JOIN orders o      ON o.customer_id = cu.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN components c  ON c.component_id = oi.component_id
GROUP BY cu.full_name
HAVING SUM(oi.quantity * c.price) > 1500
ORDER BY total_spent DESC;

SELECT cu.full_name, COUNT(o.order_id) AS orders_count
FROM customers cu
LEFT JOIN orders o ON o.customer_id = cu.customer_id
GROUP BY cu.full_name
ORDER BY orders_count DESC, cu.full_name;

SELECT name, price
FROM components
WHERE price > (SELECT AVG(price) FROM components)
ORDER BY price DESC;

SELECT c.name, c.price, c.category_id
FROM components c
WHERE c.price > (
    SELECT AVG(c2.price)
    FROM components c2
    WHERE c2.category_id = c.category_id
)
ORDER BY c.category_id, c.price DESC;


SELECT full_name, city
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM orders);


SELECT c.name
FROM components c
WHERE EXISTS (SELECT 1 FROM reviews r WHERE r.component_id = c.component_id);

SELECT category, revenue
FROM (
    SELECT cat.name AS category,
           SUM(oi.quantity * c.price) AS revenue
    FROM order_items oi
    JOIN components c   ON c.component_id = oi.component_id
    JOIN categories cat ON cat.category_id = c.category_id
    GROUP BY cat.name
) t
WHERE revenue > (
    SELECT AVG(revenue) FROM (
        SELECT SUM(oi.quantity * c.price) AS revenue
        FROM order_items oi
        JOIN components c ON c.component_id = oi.component_id
        GROUP BY c.category_id
    ) x
)
ORDER BY revenue DESC;



       CASE
           WHEN price < 100 THEN 'budget'
           WHEN price < 400 THEN 'mid-range'
           ELSE 'premium'
       END AS segment
FROM components
ORDER BY price;

SELECT CASE
           WHEN price < 100 THEN 'budget'
           WHEN price < 400 THEN 'mid-range'
           ELSE 'premium'
       END AS segment,
       COUNT(*) AS items
FROM components
GROUP BY 1
ORDER BY items DESC;

SELECT name, stock,
       CASE
           WHEN stock = 0  THEN 'out of stock'
           WHEN stock < 10 THEN 'low stock'
           ELSE 'in stock'
       END AS stock_status
FROM components
ORDER BY stock;

SELECT DISTINCT component_id FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_date < '2025-07-01'
UNION
SELECT DISTINCT component_id FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_date >= '2025-07-01'
ORDER BY component_id;


SELECT component_id FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_date < '2025-07-01'
INTERSECT
SELECT component_id FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_date >= '2025-07-01'
ORDER BY component_id;


SELECT component_id, name FROM components
WHERE component_id IN (
    SELECT component_id FROM components
    EXCEPT
    SELECT component_id FROM order_items
);



SELECT cat.name AS category,
       c.name   AS component,
       c.price,
       ROW_NUMBER() OVER (PARTITION BY cat.name ORDER BY c.price DESC) AS rn
FROM components c
JOIN categories cat ON cat.category_id = c.category_id;


SELECT category, component, price
FROM (
    SELECT cat.name AS category,
           c.name   AS component,
           c.price,
           ROW_NUMBER() OVER (PARTITION BY cat.name ORDER BY c.price DESC) AS rn
    FROM components c
    JOIN categories cat ON cat.category_id = c.category_id
) t
WHERE rn <= 2
ORDER BY category, price DESC;


SELECT cu.full_name,
       SUM(oi.quantity * c.price) AS total_spent,
       RANK() OVER (ORDER BY SUM(oi.quantity * c.price) DESC) AS spend_rank
FROM customers cu
JOIN orders o       ON o.customer_id = cu.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN components c   ON c.component_id = oi.component_id
GROUP BY cu.full_name
ORDER BY spend_rank;

SELECT cat.name AS category,
       m.name   AS manufacturer,
       COUNT(*) AS items,
       RANK() OVER (PARTITION BY cat.name ORDER BY COUNT(*) DESC) AS rnk
FROM components c
JOIN categories cat   ON cat.category_id = c.category_id
JOIN manufacturers m  ON m.manufacturer_id = c.manufacturer_id
GROUP BY cat.name, m.name
ORDER BY cat.name, rnk;


WITH order_totals AS (
    SELECT o.order_id, o.customer_id, o.order_date,
           SUM(oi.quantity * c.price) AS order_total
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    JOIN components c   ON c.component_id = oi.component_id
    GROUP BY o.order_id, o.customer_id, o.order_date
)
SELECT customer_id, order_id, order_date, order_total,
       SUM(order_total) OVER (PARTITION BY customer_id ORDER BY order_date) AS running_total
FROM order_totals
ORDER BY customer_id, order_date;


SELECT cat.name AS category,
       c.name   AS component,
       c.price,
       ROUND(AVG(c.price) OVER (PARTITION BY cat.name), 2) AS category_avg,
       ROUND(c.price - AVG(c.price) OVER (PARTITION BY cat.name), 2) AS diff_from_avg
FROM components c
JOIN categories cat ON cat.category_id = c.category_id
ORDER BY cat.name, diff_from_avg DESC;

