/*
Таблица магазинов
название (name), адрес (address) для магазина
*/
CREATE TABLE shop (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address VARCHAR(500) NOT NULL
);

/*
Таблица покупателя
номер телефона (phone) и имя (name) для клиентов
*/
CREATE TABLE client (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(16) NOT NULL UNIQUE
);

/*
Таблица продуктов
название (name), цена (price) и количество штук (count) для продуктов
*/
CREATE TABLE product (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    count INTEGER NOT NULL,
    shop_id INTEGER NOT NULL,
    FOREIGN KEY (shop_id) REFERENCES shop(id) ON DELETE CASCADE
);

/*
Таблица заказов
дата и время создания заказа (created_at), кто кому продал заказ
*/
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    shop_id INTEGER NOT NULL,
    client_id INTEGER NOT NULL,
    FOREIGN KEY (shop_id) REFERENCES shop(id) ON DELETE CASCADE,
    FOREIGN KEY (client_id) REFERENCES client(id) ON DELETE RESTRICT
);

/*
Таблица соответствий продуктов и заказов
какие продукты вошли в какой заказ и с какой ценой — соответствие заказов и продуктов
*/
CREATE TABLE order_product (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES product(id) ON DELETE RESTRICT
);

/*
Запросы
*/

INSERT INTO shop (name, address) VALUES
('Дикси', 'Большой Златоустинский пер., 3/5с1, Москва'),
('Магнит', 'Большая Татарская ул., 36, Москва'),
('Пятерочка', 'Комсомольская площадь, 6, Москва'),
('ЛеманаПро', 'ш. Энтузиастов, 12, корп. 2, Москва'),
('Глобус', 'Широкая ул., 2А, Москва');

INSERT INTO client (name, phone) VALUES
('Иванов Иван Иванович', '+7(916)123-45-67'),
('Петров Сергей Николаевич', '+7(903)123-45-67'),
('Кузнецова Марина Михайловна', '+7(950)123-45-67'),
('Попова Екатерина Дмитриевна', '+7(999)123-45-67'),
('Николаев Владимир Сергеевич', '+7(905)123-45-67');

INSERT INTO product (name, price, count, shop_id) VALUES
('Хлеб Дарницкий', 60.00, 15, 1),
('Молоко цельное', 100.50, 10, 1),
('Колбаса Дмитрогорская', 500.00, 20, 2),
('Гвозди, 100 мм', 890.00, 3, 3),
('Кофе Арабика', 1350.00, 10, 4);

INSERT INTO orders (shop_id, client_id, created_at) VALUES
(1, 1, NOW()),
(2, 2, NOW()),
(3, 3, NOW()),
(4, 4, NOW()),
(5, 5, NOW());

INSERT INTO order_product (order_id, product_id, price, quantity) VALUES
-- Заказ #1 (из магазина 1)
(1, 1, 60.00, 2),
(1, 2, 100.50, 1),
(2, 3, 500.00, 1),
(3, 4, 890.00, 1),
(4, 5, 1350.00, 1);
