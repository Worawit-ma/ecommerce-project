-- ══════════════════════════════════════════════════════════════
-- SAMPLE DATA — E-Commerce Database
-- ══════════════════════════════════════════════════════════════
-- รัน: psql -h HOST -p PORT -U USER -d ecommerce_db -f sample-data.sql
-- ══════════════════════════════════════════════════════════════

DO $$
DECLARE
    -- User IDs
    u_alice   bigint;
    u_bob     bigint;
    u_carol   bigint;

    -- Product IDs
    p_macbook  bigint;
    p_iphone   bigint;
    p_sony     bigint;
    p_monitor  bigint;
    p_mouse    bigint;
    p_keyboard bigint;
    p_polo     bigint;
    p_jeans    bigint;
    p_cleancode bigint;
    p_ddia     bigint;

    -- Order IDs
    o1 bigint; o2 bigint; o3 bigint; o4 bigint; o5 bigint;

    -- Cart IDs
    c_alice bigint;
    c_carol bigint;

BEGIN

-- ─────────────────────────────────────────────────────────────
-- USERS
-- ─────────────────────────────────────────────────────────────
INSERT INTO users (active, address, city, country, created_at, email,
                   first_name, last_name, password, phone, role, state, updated_at, zip_code)
VALUES
    (true,  '1 ถ.สุขุมวิท',    'กรุงเทพฯ',   'Thailand', NOW(), 'admin@shop.com',
     'สมชาย', 'ใจดี',    'admin1234',  '081-000-0001', 'ADMIN',    'กรุงเทพฯ',   NOW(), '10110'),
    (true,  '42 Sukhumvit Rd', 'Bangkok',    'Thailand', NOW(), 'alice@example.com',
     'Alice',  'Johnson', 'alice1234',  '081-111-0001', 'CUSTOMER', 'Bangkok',    NOW(), '10110'),
    (true,  '88 Silom Rd',     'Bangkok',    'Thailand', NOW(), 'bob@example.com',
     'Bob',    'Smith',   'bob1234',    '082-222-0002', 'CUSTOMER', 'Bangkok',    NOW(), '10500'),
    (true,  '15 Nimman Rd',    'Chiang Mai', 'Thailand', NOW(), 'carol@example.com',
     'Carol',  'Lee',     'carol1234',  '083-333-0003', 'CUSTOMER', 'Chiang Mai', NOW(), '50200'),
    (false, '7 Phuket Town',   'Phuket',     'Thailand', NOW(), 'dave@example.com',
     'Dave',   'Brown',   'dave1234',   '084-444-0004', 'CUSTOMER', 'Phuket',     NOW(), '83000')
ON CONFLICT (email) DO NOTHING;

SELECT id INTO u_alice FROM users WHERE email = 'alice@example.com';
SELECT id INTO u_bob   FROM users WHERE email = 'bob@example.com';
SELECT id INTO u_carol FROM users WHERE email = 'carol@example.com';

-- ─────────────────────────────────────────────────────────────
-- PRODUCTS  (ใช้ WHERE NOT EXISTS เพราะ sku ไม่มี UNIQUE constraint)
-- ─────────────────────────────────────────────────────────────
INSERT INTO products (active, category, created_at, description, image_url, name, price, quantity, rating, review_count, sku, updated_at)
SELECT true,'Electronics',NOW(),'Apple M3 Pro 18GB 512GB SSD','https://via.placeholder.com/300','MacBook Pro 14"',62900.00,5,4.9,120,'MAC-PRO-14-001',NOW()
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'MAC-PRO-14-001');

INSERT INTO products (active, category, created_at, description, image_url, name, price, quantity, rating, review_count, sku, updated_at)
SELECT true,'Electronics',NOW(),'Titanium 256GB Natural Titanium','https://via.placeholder.com/300','iPhone 15 Pro',42900.00,10,4.8,95,'IPHONE-15P-256',NOW()
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'IPHONE-15P-256');

INSERT INTO products (active, category, created_at, description, image_url, name, price, quantity, rating, review_count, sku, updated_at)
SELECT true,'Electronics',NOW(),'Wireless noise-cancelling headphones','https://via.placeholder.com/300','Sony WH-1000XM5',9900.00,30,4.8,60,'SONY-WH1000XM5',NOW()
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'SONY-WH1000XM5');

INSERT INTO products (active, category, created_at, description, image_url, name, price, quantity, rating, review_count, sku, updated_at)
SELECT true,'Electronics',NOW(),'IPS 144Hz USB-C 27 inch','https://via.placeholder.com/300','LG 27" 4K Monitor',12900.00,8,4.5,45,'LG-27-4K-001',NOW()
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'LG-27-4K-001');

INSERT INTO products (active, category, created_at, description, image_url, name, price, quantity, rating, review_count, sku, updated_at)
SELECT true,'Electronics',NOW(),'Advanced wireless ergonomic mouse','https://via.placeholder.com/300','Logitech MX Master 3',2900.00,50,4.7,88,'LOGI-MXMASTER3',NOW()
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'LOGI-MXMASTER3');

INSERT INTO products (active, category, created_at, description, image_url, name, price, quantity, rating, review_count, sku, updated_at)
SELECT true,'Electronics',NOW(),'Wireless mechanical keyboard Aluminum','https://via.placeholder.com/300','Keychron K2 Pro',3500.00,20,4.6,55,'KEYCHRON-K2PRO',NOW()
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'KEYCHRON-K2PRO');

INSERT INTO products (active, category, created_at, description, image_url, name, price, quantity, rating, review_count, sku, updated_at)
SELECT true,'Clothing',NOW(),'ผ้า Cotton 100% ระบายอากาศดี','https://via.placeholder.com/300','เสื้อโปโล Classic',590.00,100,4.3,30,'POLO-CLASSIC-M',NOW()
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'POLO-CLASSIC-M');

INSERT INTO products (active, category, created_at, description, image_url, name, price, quantity, rating, review_count, sku, updated_at)
SELECT true,'Clothing',NOW(),'Denim Slim Fit Stretch','https://via.placeholder.com/300','กางเกงยีนส์ Slim Fit',890.00,80,4.2,42,'JEANS-SLIM-32',NOW()
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'JEANS-SLIM-32');

INSERT INTO products (active, category, created_at, description, image_url, name, price, quantity, rating, review_count, sku, updated_at)
SELECT true,'Books',NOW(),'Robert C. Martin — การเขียน Code ที่ดี','https://via.placeholder.com/300','Clean Code',750.00,25,4.9,200,'BOOK-CLEANCODE',NOW()
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'BOOK-CLEANCODE');

INSERT INTO products (active, category, created_at, description, image_url, name, price, quantity, rating, review_count, sku, updated_at)
SELECT true,'Books',NOW(),'Martin Kleppmann — ออกแบบระบบ Data-Intensive','https://via.placeholder.com/300','Designing Data-Intensive Applications',950.00,15,4.9,250,'BOOK-DDIA-001',NOW()
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'BOOK-DDIA-001');

SELECT id INTO p_macbook  FROM products WHERE sku = 'MAC-PRO-14-001';
SELECT id INTO p_iphone   FROM products WHERE sku = 'IPHONE-15P-256';
SELECT id INTO p_sony     FROM products WHERE sku = 'SONY-WH1000XM5';
SELECT id INTO p_monitor  FROM products WHERE sku = 'LG-27-4K-001';
SELECT id INTO p_mouse    FROM products WHERE sku = 'LOGI-MXMASTER3';
SELECT id INTO p_keyboard FROM products WHERE sku = 'KEYCHRON-K2PRO';
SELECT id INTO p_polo     FROM products WHERE sku = 'POLO-CLASSIC-M';
SELECT id INTO p_jeans    FROM products WHERE sku = 'JEANS-SLIM-32';
SELECT id INTO p_cleancode FROM products WHERE sku = 'BOOK-CLEANCODE';
SELECT id INTO p_ddia     FROM products WHERE sku = 'BOOK-DDIA-001';

-- ─────────────────────────────────────────────────────────────
-- ORDERS
-- ─────────────────────────────────────────────────────────────
INSERT INTO orders (created_at, delivered_date, notes, order_number, shipped_date,
                    shipping_address, shipping_city, shipping_cost, shipping_country,
                    shipping_state, shipping_zip_code, status, tax_amount, total_amount, updated_at, user_id)
VALUES
    ('2024-12-01 10:00:00', '2024-12-05 11:00:00', 'กรุณาส่งในเวลาทำการ', 'ORD-2024-000001', '2024-12-03 14:00:00',
     '42 Sukhumvit Rd', 'Bangkok',   50.00, 'Thailand', 'Bangkok',    '10110', 'DELIVERED', 990.00,  13740.00, NOW(), u_alice),
    ('2024-12-10 09:30:00', NULL,                   NULL,                  'ORD-2024-000002', '2024-12-12 08:00:00',
     '88 Silom Rd',     'Bangkok',   80.00, 'Thailand', 'Bangkok',    '10500', 'SHIPPED',   770.00,  10890.00, NOW(), u_bob),
    ('2024-12-15 20:00:00', NULL,                   NULL,                  'ORD-2024-000003', NULL,
     '42 Sukhumvit Rd', 'Bangkok',   50.00, 'Thailand', 'Bangkok',    '10110', 'PENDING',   250.00,   3540.00, NOW(), u_alice),
    ('2024-12-08 15:00:00', NULL,                   'ขอยกเลิก เปลี่ยนใจ', 'ORD-2024-000004', NULL,
     '15 Nimman Rd',    'Chiang Mai',60.00, 'Thailand', 'Chiang Mai', '50200', 'CANCELLED', 125.00,   1780.00, NOW(), u_carol),
    ('2024-12-16 12:00:00', NULL,                   'ของชิ้นใหญ่ โทรก่อนส่ง','ORD-2024-000005',NULL,
     '88 Silom Rd',     'Bangkok',  200.00, 'Thailand', 'Bangkok',    '10500', 'CONFIRMED', 4500.00, 63900.00, NOW(), u_bob)
ON CONFLICT (order_number) DO NOTHING;

SELECT id INTO o1 FROM orders WHERE order_number = 'ORD-2024-000001';
SELECT id INTO o2 FROM orders WHERE order_number = 'ORD-2024-000002';
SELECT id INTO o3 FROM orders WHERE order_number = 'ORD-2024-000003';
SELECT id INTO o4 FROM orders WHERE order_number = 'ORD-2024-000004';
SELECT id INTO o5 FROM orders WHERE order_number = 'ORD-2024-000005';

-- ─────────────────────────────────────────────────────────────
-- ORDER ITEMS  (skip ถ้า order นั้นมี items อยู่แล้ว)
-- ─────────────────────────────────────────────────────────────
IF NOT EXISTS (SELECT 1 FROM order_items WHERE order_id = o1) THEN
    INSERT INTO order_items (order_id, product_id, quantity, price, subtotal) VALUES
        (o1, p_sony,     1, 9900.00,  9900.00),
        (o1, p_mouse,    1, 2900.00,  2900.00),
        (o1, p_keyboard, 1, 3500.00,  3500.00);
END IF;

IF NOT EXISTS (SELECT 1 FROM order_items WHERE order_id = o2) THEN
    INSERT INTO order_items (order_id, product_id, quantity, price, subtotal) VALUES
        (o2, p_monitor, 1, 12900.00, 12900.00),
        (o2, p_mouse,   2,  2900.00,  5800.00);
END IF;

IF NOT EXISTS (SELECT 1 FROM order_items WHERE order_id = o3) THEN
    INSERT INTO order_items (order_id, product_id, quantity, price, subtotal) VALUES
        (o3, p_cleancode, 1,  750.00,  750.00),
        (o3, p_ddia,      2,  950.00, 1900.00);
END IF;

IF NOT EXISTS (SELECT 1 FROM order_items WHERE order_id = o4) THEN
    INSERT INTO order_items (order_id, product_id, quantity, price, subtotal) VALUES
        (o4, p_polo,  2, 590.00, 1180.00),
        (o4, p_jeans, 1, 890.00,  890.00);
END IF;

IF NOT EXISTS (SELECT 1 FROM order_items WHERE order_id = o5) THEN
    INSERT INTO order_items (order_id, product_id, quantity, price, subtotal) VALUES
        (o5, p_macbook, 1, 62900.00, 62900.00);
END IF;

-- ─────────────────────────────────────────────────────────────
-- CARTS
-- ─────────────────────────────────────────────────────────────
INSERT INTO carts (created_at, updated_at, user_id) VALUES (NOW(), NOW(), u_alice) ON CONFLICT (user_id) DO NOTHING;
INSERT INTO carts (created_at, updated_at, user_id) VALUES (NOW(), NOW(), u_carol) ON CONFLICT (user_id) DO NOTHING;

SELECT id INTO c_alice FROM carts WHERE user_id = u_alice;
SELECT id INTO c_carol FROM carts WHERE user_id = u_carol;

-- ─────────────────────────────────────────────────────────────
-- CART ITEMS  (skip ถ้า cart นั้นมีของอยู่แล้ว)
-- ─────────────────────────────────────────────────────────────
IF NOT EXISTS (SELECT 1 FROM cart_items WHERE cart_id = c_alice) THEN
    INSERT INTO cart_items (cart_id, product_id, quantity, price) VALUES
        (c_alice, p_iphone, 1, 42900.00),
        (c_alice, p_sony,   1,  9900.00);
END IF;

IF NOT EXISTS (SELECT 1 FROM cart_items WHERE cart_id = c_carol) THEN
    INSERT INTO cart_items (cart_id, product_id, quantity, price) VALUES
        (c_carol, p_polo,  3, 590.00),
        (c_carol, p_jeans, 1, 890.00);
END IF;

RAISE NOTICE '✓ Sample data inserted successfully';

END $$;

-- ══════════════════════════════════════════════════════════════
-- VERIFY
-- ══════════════════════════════════════════════════════════════
SELECT '── USERS ──' AS section, id, email, first_name ||' '|| last_name AS name, role, active
FROM users ORDER BY id;

SELECT '── PRODUCTS ──' AS section, id, name, price, quantity, category, rating
FROM products WHERE active = true ORDER BY category, name;

SELECT '── ORDERS ──' AS section, o.id, o.order_number, u.email, o.status, o.total_amount
FROM orders o JOIN users u ON u.id = o.user_id ORDER BY o.id;

SELECT '── ORDER ITEMS ──' AS section, oi.id, o.order_number, p.name, oi.quantity, oi.price, oi.subtotal
FROM order_items oi
JOIN orders  o ON o.id = oi.order_id
JOIN products p ON p.id = oi.product_id
ORDER BY o.id, oi.id;

SELECT '── CART ITEMS ──' AS section, u.email, p.name, ci.quantity, ci.price
FROM cart_items ci
JOIN carts    c ON c.id = ci.cart_id
JOIN users    u ON u.id = c.user_id
JOIN products p ON p.id = ci.product_id
ORDER BY u.id;
