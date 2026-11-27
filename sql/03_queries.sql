-- 03_queries.sql
-- Пять запросов по требованиям практического задания.

-- 1. Агрегатные функции: количество заказов, общая и средняя сумма.
SELECT
    COUNT(*) AS orders_count,
    SUM(total_amount) AS total_order_amount,
    ROUND(AVG(total_amount), 2) AS average_order_amount
FROM customer_order;

-- 2. JOIN между тремя таблицами: клиент, его заказ и платежи по этому заказу.
SELECT
    c.full_name AS client_name,
    co.order_id,
    co.total_amount AS order_amount,
    p.payment_id,
    p.amount AS payment_amount,
    p.status AS payment_status
FROM client AS c
JOIN customer_order AS co ON co.client_id = c.client_id
LEFT JOIN payment AS p ON p.order_id = co.order_id
ORDER BY co.order_id, p.payment_id;

-- 3. GROUP BY: количество заказов и их суммарная стоимость по каждому туроператору.
SELECT
    op.name AS operator_name,
    COUNT(co.order_id) AS orders_count,
    COALESCE(SUM(co.total_amount), 0) AS total_amount
FROM tour_operator AS op
LEFT JOIN customer_order AS co ON co.operator_id = op.operator_id
GROUP BY op.operator_id, op.name
ORDER BY total_amount DESC;

-- 4. Вложенный запрос: заказы, сумма которых выше средней суммы всех заказов.
SELECT
    order_id,
    client_id,
    status,
    total_amount
FROM customer_order
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM customer_order
)
ORDER BY total_amount DESC;

-- 5. Условный оператор CASE: текстовая классификация статуса и размера заказа.
SELECT
    order_id,
    status,
    CASE status
        WHEN 'new'       THEN 'Новый заказ'
        WHEN 'pending'   THEN 'Ожидает оплаты'
        WHEN 'paid'      THEN 'Оплачен'
        WHEN 'cancelled' THEN 'Отменён'
        ELSE 'Неизвестный статус'
    END AS status_description,
    total_amount,
    CASE
        WHEN total_amount >= 150000 THEN 'Крупный заказ'
        WHEN total_amount >= 80000  THEN 'Средний заказ'
        ELSE 'Небольшой заказ'
    END AS amount_category
FROM customer_order
ORDER BY order_id;
