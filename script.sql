CREATE TABLE customers (
customer_id SERIAL PRIMARY KEY,
full_name TEXT NOT NULL,
city TEXT NOT NULL,
registered_at DATE NOT NULL
);

CREATE TABLE products (
product_id SERIAL PRIMARY KEY,
product_name TEXT NOT NULL,
category TEXT NOT NULL,
price NUMERIC(10, 2) NOT NULL
);

CREATE TABLE orders (
order_id SERIAL PRIMARY KEY,
customer_id INT NOT NULL REFERENCES customers(customer_id),
order_date DATE NOT NULL,
status TEXT NOT NULL
);

CREATE TABLE order_items (
order_item_id SERIAL PRIMARY KEY,
order_id INT NOT NULL REFERENCES orders(order_id),
product_id INT NOT NULL REFERENCES products(product_id),
quantity INT NOT NULL,
unit_price NUMERIC(10, 2) NOT NULL
);

INSERT INTO customers (full_name, city, registered_at) VALUES
('Анна Смирнова', 'Москва', '2023-01-10'),
('Иван Петров', 'Санкт-Петербург', '2023-02-15'),
('Мария Иванова', 'Казань', '2023-03-20'),
('Олег Соколов', 'Москва', '2023-04-05'),
('Елена Кузнецова', 'Новосибирск', '2023-05-12'),
('Дмитрий Волков', 'Казань', '2023-06-01');

INSERT INTO products (product_name, category, price) VALUES
('Ноутбук', 'electronics', 90000),
('Смартфон', 'electronics', 60000),
('Наушники', 'electronics', 8000),
('Кофеварка', 'home', 15000),
('Кресло', 'furniture', 22000),
('Стол', 'furniture', 18000),
('Книга SQL', 'books', 2500),
('Книга Python', 'books', 3000);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-01-05', 'paid'),
(1, '2024-02-10', 'paid'),
(2, '2024-01-12', 'cancelled'),
(2, '2024-03-01', 'paid'),
(3, '2024-03-15', 'paid'),
(4, '2024-04-02', 'paid'),
(4, '2024-04-20', 'shipped'),
(5, '2024-05-11', 'paid'),
(6, '2024-05-13', 'cancelled'),
(6, '2024-06-01', 'paid');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 90000),
(1, 3, 2, 8000),
(2, 7, 1, 2500),
(2, 8, 1, 3000),
(3, 2, 1, 60000),
(4, 3, 1, 8000),
(4, 4, 1, 15000),
(5, 5, 1, 22000),
(5, 7, 2, 2500),
(6, 6, 1, 18000),
(7, 2, 1, 60000),
(7, 3, 1, 8000),
(8, 4, 2, 15000),
(9, 8, 3, 3000),
(10, 1, 1, 90000),
(10, 7, 1, 2500);
