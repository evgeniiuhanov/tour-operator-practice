-- 02_data.sql
-- Пример тестовых данных. Повторный запуск не создаёт дубликаты по первичным ключам.

INSERT INTO tour_operator (operator_id, name, email, phone) VALUES
    (1, 'Мир путешествий', 'info@mirtravel.example', '+7-900-111-11-11'),
    (2, 'Глобус Тур', 'hello@globustour.example', '+7-900-222-22-22'),
    (3, 'Отдых Плюс', 'sales@otdyhplus.example', '+7-900-333-33-33')
ON CONFLICT (operator_id) DO NOTHING;

INSERT INTO client (client_id, full_name, email, phone) VALUES
    (1, 'Иван Петров', 'ivan.petrov@example.com', '+7-910-111-11-11'),
    (2, 'Мария Смирнова', 'maria.smirnova@example.com', '+7-910-222-22-22'),
    (3, 'Алексей Иванов', 'alex.ivanov@example.com', '+7-910-333-33-33'),
    (4, 'Ольга Соколова', 'olga.sokolova@example.com', '+7-910-444-44-44'),
    (5, 'Дмитрий Волков', 'd.volkov@example.com', '+7-910-555-55-55')
ON CONFLICT (client_id) DO NOTHING;

INSERT INTO customer_order (order_id, client_id, operator_id, created_at, status, total_amount, currency) VALUES
    (1001, 1, 1, TIMESTAMP '2026-10-01 10:15:00', 'paid',      145000.00, 'RUB'),
    (1002, 2, 2, TIMESTAMP '2026-10-03 12:30:00', 'pending',    78000.00, 'RUB'),
    (1003, 1, 1, TIMESTAMP '2026-10-05 09:00:00', 'paid',      240000.00, 'RUB'),
    (1004, 3, 3, TIMESTAMP '2026-10-08 15:45:00', 'cancelled',  52000.00, 'RUB'),
    (1005, 4, 2, TIMESTAMP '2026-10-12 11:20:00', 'new',        99000.00, 'RUB'),
    (1006, 5, 3, TIMESTAMP '2026-10-15 16:10:00', 'paid',      180000.00, 'RUB')
ON CONFLICT (order_id) DO NOTHING;

INSERT INTO payment (payment_id, order_id, amount, payment_method, status, paid_at, transaction_id) VALUES
    (9001, 1001, 145000.00, 'card',          'successful', TIMESTAMP '2026-10-01 10:20:00', 'TX-1001-A'),
    (9002, 1002,  78000.00, 'card',          'pending',    NULL,                          'TX-1002-A'),
    (9003, 1003, 120000.00, 'bank_transfer', 'failed',     NULL,                          'TX-1003-A'),
    (9004, 1003, 120000.00, 'card',          'successful', TIMESTAMP '2026-10-05 10:00:00', 'TX-1003-B'),
    (9005, 1004,  52000.00, 'card',          'refunded',   TIMESTAMP '2026-10-08 16:00:00', 'TX-1004-A'),
    (9006, 1005,  99000.00, 'bank_transfer', 'pending',    NULL,                          'TX-1005-A'),
    (9007, 1006, 180000.00, 'card',          'successful', TIMESTAMP '2026-10-15 16:20:00', 'TX-1006-A')
ON CONFLICT (payment_id) DO NOTHING;

-- Синхронизируем счётчики IDENTITY с явно добавленными идентификаторами.
SELECT setval(pg_get_serial_sequence('tour_operator', 'operator_id'), (SELECT MAX(operator_id) FROM tour_operator));
SELECT setval(pg_get_serial_sequence('client', 'client_id'), (SELECT MAX(client_id) FROM client));
SELECT setval(pg_get_serial_sequence('customer_order', 'order_id'), (SELECT MAX(order_id) FROM customer_order));
SELECT setval(pg_get_serial_sequence('payment', 'payment_id'), (SELECT MAX(payment_id) FROM payment));
