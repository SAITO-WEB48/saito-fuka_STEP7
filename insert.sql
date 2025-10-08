SET NAMES utf8mb4;
USE testdb;

-- データベースを選択
USE testdb;

-- usersテーブル
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    created_at DATE
);

INSERT INTO users (id, name, age, gender, created_at) VALUES
(1, '山田太郎', 28, 'male', '2024-01-10'),
(2, '佐藤花子', 35, 'female', '2024-03-15'),
(3, '鈴木次郎', 42, 'male', '2023-08-20'),
(4, '田中美咲', 23, 'female', '2022-11-05'),
(5, '高橋健一', 30, 'male', '2024-06-01');

-- productsテーブル
CREATE TABLE products (
    id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price INT
);

INSERT INTO products (id, product_name, price) VALUES
(1, 'テレビ', 50000),
(2, '冷蔵庫', 70000),
(3, '電子レンジ', 15000),
(4, '掃除機', 20000),
(5, '炊飯器', 18000);

-- ordersテーブル
CREATE TABLE orders (
    id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO orders (id, user_id, order_date) VALUES
(1, 1, '2024-05-01'),
(2, 1, '2024-05-15'),
(3, 2, '2024-06-01'),
(4, 3, '2024-05-20'),
(5, 4, '2024-06-03'),
(6, 5, '2024-06-05');

-- order_itemsテーブル
CREATE TABLE order_items (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO order_items (id, order_id, product_id, quantity) VALUES
(1, 1, 1, 1),
(2, 1, 3, 2),
(3, 2, 1, 1),
(4, 3, 5, 1),
(5, 4, 4, 1),
(6, 4, 3, 1),
(7, 5, 2, 1),
(8, 6, 1, 1),
(9, 6, 5, 2);
