USE marketplace_db;
SELECT DATABASE();
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
SHOW TABLES;
CREATE TABLE product_category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);
SHOW TABLES;
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    category_id INT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES product_category(category_id)
);
SHOW TABLES;
INSERT INTO product_category (category_name) VALUES
('Pakaian'),
('Elektronik'),
('Olahraga');
SELECT * FROM product_category
INSERT INTO users (name,email,password) VALUES
('Andri','andri@mail.com','123'),
('Budin','budim@mail.com','123'),
('Cici','cici@mail.com','123'),
('Dona','dona@mail.com','123'),
('Eko','eko@mail.com','123'),
('kinan','kinan@mail.com','123'),
('Ginta','ginta@mail.com','123'),
('Hanif','hanif@mail.com','123'),
('Ijah','ijah@mail.com','123');
SELECT * FROM users;
INSERT INTO products (user_id,category_id,product_name,price,stock) VALUES
(1,1,'Jersey',75000,10),
(2,2,'Baju koko ',150000,5),
(3,3,'ps3',750000,2),
(4,4,'kaos kaki',50000,0),
(5,5,'handphone china',200000,7),
(6,6,'celana panjang',120000,4),
(7,7,'sepatu bola',300000,3),
(8,8,'sepatu futsal',180000,6),
(9,9,'celana pendek',95000,0),
(10,10,'jaket',450000,2),
(1,1,'laptop',8000000,9),
(2,2,'bola futsal',250000,5),
(3,3,'raket',950000,1),
(4,4,'shuttlecock',60000,8),
(5,7,'sepatu running',550000,2);
SELECT * FROM products;
describe products;
select count(*) from users;
show tables;
describe users;
describe products; 
alter table products
add user_id int not null;

alter table products
 add constraint fk_user 
 foreign key (user_id) references 
 users(user_id);
 select products_id, user_id from products;

update products 
set user_id = 1
where products_id is not null;

update products
set user_id =  1
where product_id > 0;
select product_id, user_id from products;
alter table products 
add constraint fk_user 
foreign key (user_id) references 
users(user_id);
show create table products;
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    status ENUM('pending','paid','cancelled') DEFAULT 'pending',

    CONSTRAINT fk_transaction_user
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE transaction_details (
    detail_id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_detail_transaction
    FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id),

    CONSTRAINT fk_detail_product
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO transactions (user_id, total_amount, status)
VALUES (1, 50000, 'paid');
INSERT INTO transaction_details (transaction_id, product_id, quantity, price)
VALUES (1, 1, 2, 25000);
SELECT 
    t.transaction_id,
    u.name AS customer,
    p.product_name,
    td.quantity,
    td.price
FROM transactions t
JOIN users u ON t.user_id = u.user_id
JOIN transaction_details td ON t.transaction_id = td.transaction_id
JOIN products p ON td.product_id = p.product_id;
select * from transactions;
select * from products;alter 
INSERT INTO products (user_id,category_id,product_name,price,stock) VALUES
 (1,1,'Jersey',75000,10),
 (2,2,'Baju koko ',150000,5),
 (3,3,'ps3',750000,2),
 (4,4,'kaos kaki',50000,0),
 (5,5,'handphone china',200000,7),
 (6,6,'celana panjang',120000,4),
 (7,7,'sepatu bola',300000,3),
 (8,8,'sepatu futsal',180000,6),
 (9,9,'celana pendek',95000,0),
 (10,10,'jaket',450000,2),
 (1,1,'laptop',8000000,9),
 (2,2,'bola futsal',250000,5),
 (3,3,'raket',950000,1),
 (4,4,'shuttlecock',60000,8),
 (5,7,'sepatu running',550000,2);
 select user_id from users;
 alter table products 
 add constraint fk_category
 foreign key (category_id) 
 references
 product_category (category_id);
 select * from product_category;
 select count(*) from product_category;
 select * from products;
 describe products;
 select * from products;
INSERT INTO users (username,email,password) VALUES
('user7','user7@email.com','123'),
('user8','user8@email.com','123'),
('user9','user9@email.com','123'),
('user10','user10@email.com','123');
 describe users;
 INSERT INTO users (name,email,password) VALUES
('user7','user7@email.com','123'),
('user8','user8@email.com','123'),
('user9','user9@email.com','123'),
('user10','user10@email.com','123');
 select count(*) from users;
 INSERT INTO products (user_id,category_id,product_name,price,stock) VALUES
(1,1,'Jersey',75000,10),
(2,2,'Baju koko',150000,5),
(3,3,'PS3',750000,2),
(4,4,'Kaos kaki',50000,0),
(5,5,'Handphone China',200000,7),
(6,6,'Celana panjang',120000,4),
(7,7,'Sepatu bola',300000,3),
(8,8,'Sepatu futsal',180000,6),
(9,9,'Celana pendek',95000,0),
(10,10,'Jaket',450000,2);
SELECT * FROM product_category;
SELECT COUNT(*) FROM product_category;
INSERT INTO product_category (category_name) VALUES
('Sepatu'),
('gadget'),
('komputer'),
('Lainnya');
select count(*) from product_category;
INSERT INTO products (user_id,category_id,product_name,price,stock) VALUES
(1,1,'Jersey',75000,10),
(2,2,'Baju koko',150000,5),
(3,3,'PS3',750000,2),
(4,4,'Kaos kaki',50000,0),
(5,5,'Handphone China',200000,7),
(6,6,'Celana panjang',120000,4),
(7,7,'Sepatu bola',300000,3),
(8,8,'Sepatu futsal',180000,6),
(9,9,'Celana pendek',95000,0),
(10,10,'Jaket',450000,2);
select * from products;
select count(*) from products;
select product_name, price from products;
select * from products where price between 50000 and 1000000;
select * from products where stock = 0 or price > 500000;
select * from products order by price desc limit 5;
select count(*) as total_users from users;
select count(*) as total_products from products;
select category_id, count(*) as total_produk from products
group by category_id;
select category_id, avg
 
 