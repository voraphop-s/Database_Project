INSERT INTO customer (customer_id, fullname, surname, birthday, phone_number, email)
VALUES
(1, 'Anna', 'Wong', '1998-03-12', '0812345678', 'anna.wong@example.com'),
(2, 'Matthew', 'Tan', '1995-11-05', '0897654321', 'matt.tan@example.com'),
(3, 'Suphicha', 'Rattanakorn', '2001-07-19', '0629981122', 'suphicha.rt@example.com'),
(4, 'David', 'Park', '1999-01-27', '0952233445', 'david.park@example.com'),
(5, 'Nicha', 'Prasert', '2002-09-30', '0825557711', 'nicha.prasert@example.com');

INSERT INTO flower (flower_id, name, cost)
VALUES
(1, 'Red Rose', 15.00),
(2, 'White Rose', 14.50),
(3, 'Pink Rose', 14.00),
(4, 'Sunflower', 20.00),
(5, 'Tulip Red', 18.50),
(6, 'Tulip Yellow', 18.00),
(7, 'Tulip Pink', 18.00),
(8, 'Orchid White', 25.00),
(9, 'Orchid Purple', 26.00),
(10, 'Lily White', 22.50),
(11, 'Lily Pink', 23.00),
(12, 'Baby’s Breath', 12.00),
(13, 'Carnation Pink', 10.00),
(14, 'Carnation Red', 10.00),
(15, 'Hydrangea Blue', 28.00),
(16, 'Hydrangea Pink', 27.50),
(17, 'Daisy White', 9.00),
(18, 'Daisy Yellow', 9.50),
(19, 'Peony Pink', 30.00),
(20, 'Peony White', 30.50);

INSERT INTO item (item_id, name, type, price)
VALUES
(1,   'Romantic Red Bouquet',      'bouquet', 890.00),
(2,   'Sunshine Mix Bouquet',      'bouquet', 750.00),
(3,   'Elegant White Lily Vase',   'vase',    950.00),
(4,   'Pastel Dream Flower Box',   'box',     1200.00),
(5,   'Classic Orchid Arrangement','arrangement', 1500.00),
(6,   'Red Rose Bouquet',          'bouquet', 890.00); 


INSERT INTO item_flower (item_id, flower_id, quantity)
VALUES
(1, 1, 10),
(1, 14, 5),
(2, 4, 5),
(2, 18, 8),
(3, 10, 6),
(3, 12, 4),
(4, 7, 8),
(4, 16, 2),
(4, 12, 6),
(5, 9, 3),
(5, 8, 2),
(6, 1, 10);

INSERT INTO employee (employee_id, fullname, surname, birthday, phone_number, date_hired, email, address)
VALUES
(1, 'Sirin', 'Chatmongkol', '1997-04-18', '0811122233', '2023-06-01', 'sirin.c@example.com', 'Bangkok, Thailand'),
(2, 'Mark', 'Thanaset', '1994-10-09', '0894455667', '2022-11-15', 'mark.t@example.com', 'Nonthaburi, Thailand');

INSERT INTO "order" (order_id, customer_id, order_date)
VALUES
(1, 1, '2025-01-05'),
(2, 2, '2025-01-06'),
(3, 3, '2025-01-07'),
(4, 1, '2025-01-10'),
(5, 4, '2025-01-12'),
(6, 5, '2025-01-14'),
(7, 3, '2025-01-15'),
(8, 2, '2025-01-20'),
(9, 4, '2025-01-21'),
(10, 5, '2025-01-22');

INSERT INTO order_item (order_id, item_id, quantity)
VALUES
-- Order 1
(1, 1, 1),
-- Order 2
(2, 2, 1),
(2, 4, 1),
-- Order 3
(3, 5, 1),
-- Order 4
(4, 3, 1),
-- Order 5
(5, 1, 2),
-- Order 6
(6, 4, 1),
(6, 3, 1),
-- Order 7
(7, 2, 1),
-- Order 8
(8, 5, 2),
-- Order 9
(9, 1, 1),
(9, 2, 1),
-- Order 10
(10, 1, 1),
(10, 3, 1),
(10, 4, 1);

INSERT INTO payment (payment_id, order_id, method, payment_status)
VALUES
(1, 1,  'QR',          TRUE),
(2, 2,  'Credit Card', TRUE),
(3, 3,  'Cash',        TRUE),
(4, 4,  'QR',          TRUE),
(5, 5,  'Credit Card', TRUE),
(6, 6,  'QR',          TRUE),
(7, 7,  'Cash',        TRUE),
(8, 8,  'QR',          TRUE),
(9, 9,  'Credit Card', TRUE),
(10,10, 'QR',          TRUE);

INSERT INTO work_order (workorder_id, order_id, employee_id, status)
VALUES
(1,  1, 1, TRUE),
(2,  2, 2, TRUE),
(3,  3, 1, FALSE),
(4,  4, 2, TRUE),
(5,  5, 1, FALSE),
(6,  6, 2, FALSE),
(7,  7, 1, TRUE),
(8,  8, 2, TRUE), 
(9,  9, 1, FALSE),  
(10,10,2, FALSE);   