-- 04_indexes.sql
-- Индексы ускоряют поиск и соединение таблиц по часто используемым полям.
-- Первичные и уникальные ключи уже индексируются PostgreSQL автоматически.
-- Внешние ключи автоматически индексами не создаются, поэтому добавим их вручную.

CREATE INDEX IF NOT EXISTS idx_customer_order_client_id
    ON customer_order (client_id);

CREATE INDEX IF NOT EXISTS idx_customer_order_operator_id
    ON customer_order (operator_id);

CREATE INDEX IF NOT EXISTS idx_payment_order_id
    ON payment (order_id);

-- Пример проверки плана выполнения запроса:
EXPLAIN ANALYZE
SELECT order_id, status, total_amount
FROM customer_order
WHERE client_id = 1;
