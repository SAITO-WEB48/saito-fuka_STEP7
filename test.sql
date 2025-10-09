設問1
SELECT * FROM users;

設問2
SELECT *
FROM users
WHERE created_at >= '2024-01-01' AND created_at < '2025-01-01';

設問3
SELECT *
FROM users
WHERE age<30 AND gender ='female';

設問4
SELECT product_name,price
FROM products;

設問5
SELECT u.name AS user_name, o.order_date
FROM orders o
JOIN users u 
ON u.id = o.user_id;

設問6
SELECT
  p.product_name,
  oi.quantity,
  p.price AS unit_price,
  (p.price * oi.quantity) AS amount
FROM order_items oi
JOIN products p 
ON p.id = oi.product_id;

設問7
SELECT u.name AS user_name, COUNT(o.id) AS order_count
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
GROUP BY u.id, u.name;

設問8
SELECT
  u.name AS user_name,
  COALESCE(SUM(oi.quantity * p.price), 0) AS total_amount
FROM users u
LEFT JOIN orders o       ON o.user_id = u.id
LEFT JOIN order_items oi ON oi.order_id = o.id
LEFT JOIN products p     ON p.id = oi.product_id
GROUP BY u.id, u.name;

設問9
SELECT user_name, total_amount
FROM (
  SELECT
    u.name AS user_name,
    SUM(oi.quantity * p.price) AS total_amount
  FROM users u
  JOIN orders o       ON o.user_id = u.id
  JOIN order_items oi ON oi.order_id = o.id
  JOIN products p     ON p.id = oi.product_id
  GROUP BY u.id, u.name
) t
ORDER BY total_amount DESC
LIMIT 1;

設問10
SELECT
  p.product_name,
  COALESCE(SUM(oi.quantity), 0) AS total_quantity
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.id
GROUP BY p.id, p.product_name
ORDER BY total_quantity DESC;

設問11
SELECT u.*
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
WHERE o.id IS NULL;

設問12
SELECT o.id AS order_id
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
GROUP BY o.id
HAVING COUNT(DISTINCT oi.product_id) >= 2;

設問13
SELECT DISTINCT u.name AS user_name
FROM users u
JOIN orders o       ON o.user_id = u.id
JOIN order_items oi ON oi.order_id = o.id
JOIN products p     ON p.id = oi.product_id
WHERE p.product_name = 'テレビ';

設問14
SELECT
  o.order_date,
  u.name        AS user_name,
  p.product_name,
  oi.quantity,
  (oi.quantity * p.price) AS amount
FROM orders o
JOIN users u       ON u.id = o.user_id
JOIN order_items oi ON oi.order_id = o.id
JOIN products p     ON p.id = oi.product_id
ORDER BY o.order_date, o.id, oi.id;


設問15
SELECT p.product_name
FROM products p
JOIN order_items oi ON oi.product_id = p.id
GROUP BY p.id, p.product_name
ORDER BY SUM(oi.quantity) DESC
LIMIT 1;

設問16
SELECT
  DATE_FORMAT(order_date, '%Y-%m') AS order_month,
  COUNT(*) AS order_count
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY order_month;

設問17
SELECT
  p.product_name
FROM products p
LEFT JOIN order_items oi
  ON p.id = oi.product_id
WHERE oi.product_id IS NULL;

設問18
CREATE INDEX idx_order_items_product_id ON order_items (product_id);

設問19
WITH order_totals AS (
  SELECT o.id AS order_id, o.user_id,
         SUM(oi.quantity * p.price) AS total_amount
  FROM orders o
  JOIN order_items oi ON oi.order_id = o.id
  JOIN products p    ON p.id = oi.product_id
  GROUP BY o.id, o.user_id
)
SELECT u.id, u.name, AVG(ot.total_amount) AS avg_spend_per_order
FROM users u
JOIN order_totals ot ON ot.user_id = u.id
GROUP BY u.id, u.name
ORDER BY avg_spend_per_order DESC;

設問20
SELECT u.id, u.name, MAX(o.order_date) AS latest_order_date
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
GROUP BY u.id, u.name
ORDER BY latest_order_date DESC;

設問21 
INSERT INTO users (name, age, gender, created_at)
VALUES ('中村愛', 25, 'female', '2025-06-01');

設問22
INSERT INTO products (product_name, price) 
VALUES ('エアコン', 60000);

設問23
INSERT INTO orders (id, user_id, order_date)
VALUES (10, 10, '2025-06-10');

設問24
INSERT INTO order_items (order_id, product_id, quantity)
VALUES (10, 6, 1);

設問25
UPDATE users SET age = 24 WHERE name = '田中美咲';

設問26
UPDATE products SET price = ROUND(price * 1.10);

設問27
UPDATE orders
SET order_date = '2024-05-01'
WHERE order_date < '2024-06-01';

設問28
DELETE FROM users WHERE name = '高橋健一';

設問29
DELETE FROM order_items
WHERE order_id = 5;

設問30
DELETE FROM products
WHERE id NOT IN (
  SELECT DISTINCT product_id FROM order_items
);


