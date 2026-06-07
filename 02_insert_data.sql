USE snapdeal_db;

-- ─────────────────────────────────────────────
--  CUSTOMERS (20 rows)
-- ─────────────────────────────────────────────
INSERT INTO customers (name, email, city, joined_date) VALUES
('Aarav Sharma',    'aarav.sharma@gmail.com',    'Delhi',     '2022-01-15'),
('Priya Verma',     'priya.verma@yahoo.com',     'Mumbai',    '2022-03-08'),
('Rohit Gupta',     'rohit.gupta@gmail.com',     'Bangalore', '2022-05-22'),
('Sneha Patel',     'sneha.patel@hotmail.com',   'Ahmedabad', '2022-07-11'),
('Karan Singh',     'karan.singh@gmail.com',     'Chandigarh','2022-09-03'),
('Ananya Iyer',     'ananya.iyer@gmail.com',     'Chennai',   '2022-11-19'),
('Vikram Mehta',    'vikram.mehta@outlook.com',  'Pune',      '2023-01-07'),
('Divya Nair',      'divya.nair@gmail.com',      'Kochi',     '2023-02-14'),
('Amit Joshi',      'amit.joshi@gmail.com',      'Jaipur',    '2023-03-28'),
('Pooja Rao',       'pooja.rao@yahoo.com',       'Hyderabad', '2023-04-05'),
('Nikhil Kapoor',   'nikhil.kapoor@gmail.com',   'Delhi',     '2023-05-17'),
('Ishaan Malhotra', 'ishaan.m@gmail.com',        'Noida',     '2023-06-23'),
('Riya Desai',      'riya.desai@gmail.com',      'Surat',     '2023-07-09'),
('Arjun Bhatia',    'arjun.bhatia@gmail.com',    'Mumbai',    '2023-08-18'),
('Meera Pillai',    'meera.pillai@outlook.com',  'Trivandrum','2023-09-01'),
('Siddharth Kumar', 'sid.kumar@gmail.com',       'Patna',     '2023-10-12'),
('Tanvi Saxena',    'tanvi.saxena@gmail.com',    'Lucknow',   '2023-11-25'),
('Harsh Agarwal',   'harsh.agarwal@gmail.com',   'Indore',    '2024-01-06'),
('Simran Kaur',     'simran.kaur@yahoo.com',     'Amritsar',  '2024-02-14'),
('Yash Tiwari',     'yash.tiwari@gmail.com',     'Bhopal',    '2024-03-20');

-- ─────────────────────────────────────────────
--  SELLERS (8 rows)
-- ─────────────────────────────────────────────
INSERT INTO sellers (seller_name, rating, city, joined_date) VALUES
('TechMart India',    4.8, 'Delhi',     '2021-06-01'),
('FashionHub',        4.6, 'Mumbai',    '2021-08-15'),
('GadgetZone',        4.3, 'Bangalore', '2021-11-20'),
('HomeEssentials',    3.9, 'Pune',      '2022-02-10'),
('BookWorld',         4.7, 'Chennai',   '2022-04-05'),
('SportsFit',         4.1, 'Hyderabad', '2022-07-18'),
('QuickShop',         3.2, 'Jaipur',    '2022-09-30'),
('PremiumGoods',      4.5, 'Mumbai',    '2023-01-12');

-- ─────────────────────────────────────────────
--  PRODUCTS (25 rows)
-- ─────────────────────────────────────────────
INSERT INTO products (name, category, price, seller_id) VALUES
('Samsung Galaxy M34',         'Electronics',   18999.00, 1),
('boAt Airdopes 141',          'Electronics',    1299.00, 1),
('Lenovo IdeaPad Slim 3',      'Electronics',   42999.00, 3),
('Noise ColorFit Pro 4',       'Electronics',    3499.00, 3),
('Canon EOS 1500D Camera',     'Electronics',   34999.00, 1),
('Zebronics Zeb-Dexter Mouse', 'Electronics',     499.00, 3),
('Levi\'s Men Slim Jeans',     'Fashion',        2499.00, 2),
('Zara Women Kurti',           'Fashion',        1899.00, 2),
('Nike Air Max 270',           'Fashion',        8999.00, 2),
('H&M Men\'s T-Shirt Pack',    'Fashion',         999.00, 2),
('Titan Analog Watch',         'Fashion',        3999.00, 8),
('Fastrack Sunglasses',        'Fashion',        1299.00, 2),
('Prestige Induction Cooktop', 'Home & Kitchen',  2799.00, 4),
('Milton Steel Bottle Set',    'Home & Kitchen',   699.00, 4),
('Pigeon Non-stick Kadai',     'Home & Kitchen',  1199.00, 4),
('Philips Air Purifier',       'Home & Kitchen', 12999.00, 4),
('Nilkamal Plastic Chair',     'Home & Kitchen',   899.00, 7),
('Atomic Habits',              'Books',            399.00, 5),
('The Psychology of Money',    'Books',            349.00, 5),
('Zero to One',                'Books',            299.00, 5),
('Deep Work',                  'Books',            379.00, 5),
('Ikigai',                     'Books',            249.00, 5),
('Cosco Football',             'Sports',           799.00, 6),
('Decathlon Yoga Mat',         'Sports',          1299.00, 6),
('Nivia Basketball',           'Sports',          1499.00, 6);

-- ─────────────────────────────────────────────
--  ORDERS (30 rows)
-- ─────────────────────────────────────────────
INSERT INTO orders (customer_id, order_date, status, total_amount) VALUES
(1,  '2024-01-05', 'delivered',  20298.00),
(2,  '2024-01-12', 'delivered',   4798.00),
(3,  '2024-01-18', 'returned',   18999.00),
(4,  '2024-01-25', 'delivered',   3498.00),
(5,  '2024-02-03', 'delivered',   9998.00),
(6,  '2024-02-10', 'cancelled',   1299.00),
(7,  '2024-02-15', 'delivered',  43898.00),
(8,  '2024-02-22', 'delivered',   2798.00),
(9,  '2024-03-01', 'returned',    8999.00),
(10, '2024-03-08', 'delivered',    748.00),
(11, '2024-03-15', 'delivered',  35698.00),
(12, '2024-03-22', 'delivered',   4998.00),
(13, '2024-04-02', 'returned',    2499.00),
(14, '2024-04-09', 'delivered',  13998.00),
(15, '2024-04-16', 'delivered',   1398.00),
(16, '2024-04-23', 'cancelled',   3499.00),
(17, '2024-05-01', 'delivered',   2398.00),
(18, '2024-05-08', 'delivered',  12999.00),
(19, '2024-05-15', 'returned',    1299.00),
(20, '2024-05-22', 'delivered',   3998.00),
(1,  '2024-06-01', 'delivered',    999.00),
(3,  '2024-06-08', 'delivered',   1598.00),
(5,  '2024-06-15', 'delivered',   2598.00),
(7,  '2024-06-22', 'returned',   34999.00),
(9,  '2024-07-01', 'delivered',   1498.00),
(11, '2024-07-08', 'delivered',    798.00),
(13, '2024-07-15', 'cancelled',   8999.00),
(15, '2024-07-22', 'delivered',   1248.00),
(17, '2024-08-01', 'delivered',   2297.00),
(19, '2024-08-08', 'delivered',   3598.00);

-- ─────────────────────────────────────────────
--  ORDER ITEMS (40 rows)
-- ─────────────────────────────────────────────
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,  1,  1, 18999.00),
(1,  2,  1,  1299.00),
(2,  8,  1,  1899.00),
(2,  10, 3,   999.00),
(3,  1,  1, 18999.00),
(4,  4,  1,  3499.00),
(5,  9,  1,  8999.00),
(5,  23, 1,   799.00),
(6,  2,  1,  1299.00),
(7,  3,  1, 42999.00),
(7,  14, 1,   699.00),
(7,  22, 1,   249.00),
(8,  13, 1,  2799.00),
(9,  9,  1,  8999.00),
(10, 14, 1,   699.00),
(10, 22, 1,   249.00),
(11, 5,  1, 34999.00),
(11, 2,  1,  1299.00),
(12, 7,  2,  2499.00),
(13, 7,  1,  2499.00),
(14, 4,  2,  3499.00),
(14, 16, 1, 12999.00),
(15, 20, 2,   299.00),
(15, 21, 2,   249.00),
(15, 19, 2,   349.00),
(16, 4,  1,  3499.00),
(17, 8,  1,  1899.00),
(17, 10, 1,   999.00),
(18, 16, 1, 12999.00),
(19, 2,  1,  1299.00),
(20, 11, 1,  3999.00),
(21, 10, 1,   999.00),
(22, 15, 1,  1199.00),
(22, 14, 1,   699.00),
(23, 12, 1,  1299.00),
(23, 24, 1,  1299.00),
(24, 5,  1, 34999.00),
(25, 25, 1,  1499.00),
(26, 23, 1,   799.00),
(27, 9,  1,  8999.00);
