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

INSERT INTO item (item_id, flower_id, name, type, price)
VALUES
(1, 1,  'Romantic Red Bouquet',      'bouquet', 890.00),
(2, 4,  'Sunshine Mix Bouquet',      'bouquet', 750.00),
(3, 10, 'Elegant White Lily Vase',   'vase',    950.00),
(4, 7,  'Pastel Dream Flower Box',   'box',     1200.00),
(5, 9,  'Classic Orchid Arrangement','arrangement', 1500.00); 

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