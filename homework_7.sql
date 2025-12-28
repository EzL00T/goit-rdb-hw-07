USE store_db;

-- ЗАВДАННЯ 1
-- Витягуємо рік, місяць і число з дати
SELECT 
    id,
    order_date,
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    DAY(order_date) AS order_day
FROM orders;

-- ЗАВДАННЯ 2
-- Додаємо до дати 1 день (функція DATE_ADD)
SELECT 
    id,
    order_date,
    DATE_ADD(order_date, INTERVAL 1 DAY) AS next_day
FROM orders;

-- ЗАВДАННЯ 3
-- Показуємо timestamp (секунди з початку епохи)
SELECT 
    id,
    order_date,
    UNIX_TIMESTAMP(order_date) AS timestamp_value
FROM orders;

-- ЗАВДАННЯ 4
-- Рахуємо кількість рядків у заданому періоді
SELECT COUNT(*) AS orders_count
FROM orders
WHERE order_date BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- ЗАВДАННЯ 5
-- Створюємо JSON-об’єкт з id та дати
SELECT 
    id,
    order_date,
    JSON_OBJECT('id', id, 'date', order_date) AS json_data
FROM orders;