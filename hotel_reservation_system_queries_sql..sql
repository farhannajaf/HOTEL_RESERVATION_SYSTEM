SELECT * FROM customers;

SELECT * FROM rooms;

SELECT * FROM reservations;

SELECT *
FROM customers
WHERE nationality = 'Pakistani';

SELECT *
FROM rooms
WHERE floor_number = 1;

SELECT *
FROM reservations
WHERE check_in_date > '2026-01-01';

INSERT INTO customers
(first_name, last_name, email, phone_number, nationality)
VALUES
('SQL', 'Test', 'sql.test.customer@example.com',
 '0500000000', 'Test');
 
 UPDATE customers
SET phone_number = '0555555555'
WHERE email = 'sql.test.customer@example.com';

SELECT *
FROM customers
WHERE email = 'sql.test.customer@example.com';

DELETE FROM customers
WHERE email = 'sql.test.customer@example.com';

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    r.reservation_id,
    r.check_in_date,
    r.check_out_date
FROM customers c
INNER JOIN reservations r
ON c.customer_id = r.customer_id;

SELECT
    r.reservation_id,
    rm.room_number,
    rm.floor_number,
    r.check_in_date,
    r.check_out_date
FROM reservations r
INNER JOIN rooms rm
ON r.room_id = rm.room_id;

SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customers c
LEFT JOIN reservations r
ON c.customer_id = r.customer_id
WHERE r.reservation_id IS NULL;

SELECT
    c.first_name,
    c.last_name,
    r.reservation_id,
    rm.room_number,
    s.service_name,
    rs.quantity,
    rs.service_date
FROM customers c
INNER JOIN reservations r
ON c.customer_id = r.customer_id
INNER JOIN rooms rm
ON r.room_id = rm.room_id
INNER JOIN reservation_services rs
ON r.reservation_id = rs.reservation_id
INNER JOIN services s
ON rs.service_id = s.service_id;

SELECT
    rt.type_name,
    COUNT(r.room_id) AS total_rooms
FROM room_types rt
LEFT JOIN rooms r
ON rt.room_type_id = r.room_type_id
GROUP BY rt.room_type_id, rt.type_name;

SELECT
    s.service_name,
    COUNT(rs.reservation_service_id) AS times_used
FROM services s
LEFT JOIN reservation_services rs
ON s.service_id = rs.service_id
GROUP BY s.service_id, s.service_name;

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(r.reservation_id) AS total_reservations
FROM customers c
INNER JOIN reservations r
ON c.customer_id = r.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING COUNT(r.reservation_id) > 1;

