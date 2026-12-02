CREATE DATABASE IF NOT EXISTS ecommerce_rto;
USE ecommerce_rto;

CREATE TABLE sellers (
    seller_id   INT PRIMARY KEY AUTO_INCREMENT,
    seller_name VARCHAR(100),
    seller_city VARCHAR(100),
    seller_state VARCHAR(100)
);

CREATE TABLE couriers (
    courier_id   INT PRIMARY KEY AUTO_INCREMENT,
    courier_name VARCHAR(100),
    service_type VARCHAR(50) 
);

CREATE TABLE orders (
    order_id          INT PRIMARY KEY AUTO_INCREMENT,
    seller_id         INT,
    courier_id        INT,
    customer_state    VARCHAR(100),
    payment_type      ENUM('COD','PREPAID'),
    order_date        DATE,
    dispatch_date     DATE,
    expected_delivery DATE,
    final_status      ENUM('DELIVERED','RTO','CANCELLED','IN_TRANSIT'),
    FOREIGN KEY (seller_id)   REFERENCES sellers(seller_id),
    FOREIGN KEY (courier_id)  REFERENCES couriers(courier_id)
);

CREATE TABLE order_status_log (
    log_id      INT PRIMARY KEY AUTO_INCREMENT,
    order_id    INT,
    status      VARCHAR(50), 
    status_time DATETIME,
    remarks     VARCHAR(255),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

USE ecommerce_rto;

INSERT INTO sellers (seller_name, seller_city, seller_state) VALUES
('QuickMart',    'Mumbai',   'Maharashtra'),
('DailyNeeds',  'Pune',     'Maharashtra'),
('ShopEasy',    'Delhi',    'Delhi'),
('FastGoods',   'Jaipur',   'Rajasthan'),
('MegaStore',   'Kolkata',  'West Bengal');

INSERT INTO couriers (courier_name, service_type) VALUES
('BlueDart',  'express'),
('Delhivery', 'standard'),
('DTDC',      'standard'),
('Ekart',     'express'),
('XpressBees','standard');

INSERT INTO orders (seller_id, courier_id, customer_state, payment_type, order_date, dispatch_date, expected_delivery, final_status) VALUES
(1, 1, 'Maharashtra',  'PREPAID', '2024-01-02', '2024-01-03', '2024-01-07', 'DELIVERED'),
(1, 2, 'Rajasthan',    'COD',     '2024-01-03', '2024-01-05', '2024-01-10', 'RTO'),
(2, 3, 'Uttar Pradesh','COD',     '2024-01-04', '2024-01-06', '2024-01-11', 'RTO'),
(2, 1, 'Delhi',        'PREPAID', '2024-01-05', '2024-01-06', '2024-01-09', 'DELIVERED'),
(3, 4, 'Bihar',        'COD',     '2024-01-06', '2024-01-09', '2024-01-15', 'RTO'),
(3, 2, 'Maharashtra',  'PREPAID', '2024-01-07', '2024-01-08', '2024-01-12', 'DELIVERED'),
(4, 5, 'Rajasthan',    'COD',     '2024-01-08', '2024-01-11', '2024-01-16', 'CANCELLED'),
(4, 3, 'Jharkhand',    'COD',     '2024-01-09', '2024-01-12', '2024-01-18', 'RTO'),
(5, 1, 'West Bengal',  'PREPAID', '2024-01-10', '2024-01-11', '2024-01-14', 'DELIVERED'),
(5, 4, 'Odisha',       'COD',     '2024-01-11', '2024-01-14', '2024-01-19', 'RTO'),
(1, 5, 'Gujarat',      'PREPAID', '2024-01-12', '2024-01-13', '2024-01-17', 'DELIVERED'),
(2, 2, 'Bihar',        'COD',     '2024-01-13', '2024-01-16', '2024-01-21', 'RTO'),
(3, 3, 'Delhi',        'COD',     '2024-01-14', '2024-01-15', '2024-01-19', 'DELIVERED'),
(4, 1, 'Assam',        'COD',     '2024-01-15', '2024-01-19', '2024-01-24', 'RTO'),
(5, 2, 'Tamil Nadu',   'PREPAID', '2024-01-16', '2024-01-17', '2024-01-21', 'DELIVERED'),
(1, 4, 'Uttar Pradesh','COD',     '2024-01-17', '2024-01-20', '2024-01-25', 'RTO'),
(2, 5, 'Karnataka',    'PREPAID', '2024-01-18', '2024-01-19', '2024-01-23', 'DELIVERED'),
(3, 1, 'Rajasthan',    'COD',     '2024-01-19', '2024-01-23', '2024-01-28', 'RTO'),
(4, 2, 'West Bengal',  'PREPAID', '2024-01-20', '2024-01-21', '2024-01-25', 'DELIVERED'),
(5, 3, 'Bihar',        'COD',     '2024-01-21', '2024-01-25', '2024-01-30', 'RTO');


INSERT INTO order_status_log (order_id, status, status_time, remarks) VALUES
(1, 'PLACED',           '2024-01-02 10:00:00', NULL),
(1, 'DISPATCHED',       '2024-01-03 14:00:00', NULL),
(1, 'OUT_FOR_DELIVERY', '2024-01-07 08:00:00', NULL),
(1, 'DELIVERED',        '2024-01-07 15:30:00', 'Delivered to customer'),

(2, 'PLACED',           '2024-01-03 11:00:00', NULL),
(2, 'DISPATCHED',       '2024-01-05 13:00:00', NULL),
(2, 'OUT_FOR_DELIVERY', '2024-01-10 09:00:00', NULL),
(2, 'RTO_INITIATED',    '2024-01-10 16:00:00', 'Customer refused delivery'),
(2, 'RTO',              '2024-01-12 12:00:00', 'Returned to origin'),

(3, 'PLACED',           '2024-01-04 09:30:00', NULL),
(3, 'DISPATCHED',       '2024-01-06 11:00:00', NULL),
(3, 'OUT_FOR_DELIVERY', '2024-01-11 10:00:00', NULL),
(3, 'RTO_INITIATED',    '2024-01-11 17:00:00', 'Address not found'),
(3, 'RTO',              '2024-01-13 14:00:00', 'Returned to origin'),

(4, 'PLACED',           '2024-01-05 08:00:00', NULL),
(4, 'DISPATCHED',       '2024-01-06 16:00:00', NULL),
(4, 'OUT_FOR_DELIVERY', '2024-01-09 09:30:00', NULL),
(4, 'DELIVERED',        '2024-01-09 13:00:00', 'Delivered to customer'),

(5, 'PLACED',           '2024-01-06 10:00:00', NULL),
(5, 'DISPATCHED',       '2024-01-09 15:00:00', NULL),
(5, 'OUT_FOR_DELIVERY', '2024-01-15 08:00:00', NULL),
(5, 'RTO_INITIATED',    '2024-01-15 18:00:00', 'Customer not available'),
(5, 'RTO',              '2024-01-17 11:00:00', 'Returned to origin');


USE ecommerce_rto;

-- ─────────────────────────────────────────────
-- 1. FULL ORDER JOURNEY  (CTEs + JOINs)
--    Traces every order from placement to final status
-- ─────────────────────────────────────────────
WITH order_journey AS (
    SELECT
        o.order_id,
        s.seller_name,
        c.courier_name,
        o.customer_state,
        o.payment_type,
        o.order_date,
        o.dispatch_date,
        o.expected_delivery,
        o.final_status,
        DATEDIFF(o.dispatch_date, o.order_date)      AS dispatch_delay_days,
        DATEDIFF(o.expected_delivery, o.order_date)  AS promised_transit_days
    FROM orders o
    JOIN sellers  s ON o.seller_id  = s.seller_id
    JOIN couriers c ON o.courier_id = c.courier_id
)
SELECT * FROM order_journey ORDER BY order_date;


-- ─────────────────────────────────────────────
-- 2. OVERALL RTO RATE BY PAYMENT TYPE
-- ─────────────────────────────────────────────
SELECT
    payment_type,
    COUNT(*)                                              AS total_orders,
    SUM(final_status = 'RTO')                             AS rto_count,
    ROUND(SUM(final_status = 'RTO') * 100.0 / COUNT(*), 2) AS rto_rate_pct
FROM orders
GROUP BY payment_type;


-- ─────────────────────────────────────────────
-- 3. RTO HOTSPOTS BY STATE
--    Find regions with highest return rates
-- ─────────────────────────────────────────────
SELECT
    customer_state,
    COUNT(*)                                                AS total_orders,
    SUM(final_status = 'RTO')                               AS rto_orders,
    ROUND(SUM(final_status = 'RTO') * 100.0 / COUNT(*), 2) AS rto_pct
FROM orders
GROUP BY customer_state
HAVING total_orders >= 1
ORDER BY rto_pct DESC;


-- ─────────────────────────────────────────────
-- 4. SELLER PERFORMANCE SCORECARD
--    Dispatch delay, cancellation rate, RTO rate
-- ─────────────────────────────────────────────
SELECT
    s.seller_name,
    COUNT(o.order_id)                                             AS total_orders,
    ROUND(AVG(DATEDIFF(o.dispatch_date, o.order_date)), 1)        AS avg_dispatch_delay,
    ROUND(SUM(o.final_status = 'RTO')       * 100.0 / COUNT(*), 2) AS rto_rate_pct,
    ROUND(SUM(o.final_status = 'CANCELLED') * 100.0 / COUNT(*), 2) AS cancel_rate_pct
FROM orders o
JOIN sellers s ON o.seller_id = s.seller_id
GROUP BY s.seller_id, s.seller_name
ORDER BY rto_rate_pct DESC;


-- ─────────────────────────────────────────────
-- 5. COURIER TRANSIT ANALYSIS
--    Compare promised vs actual delivery time
-- ─────────────────────────────────────────────
WITH delivery_times AS (
    SELECT
        o.order_id,
        c.courier_name,
        o.expected_delivery                                    AS promised_delivery,
        MAX(CASE WHEN l.status = 'DELIVERED' 
                 THEN DATE(l.status_time) END)                 AS actual_delivery,
        DATEDIFF(o.expected_delivery, o.order_date)           AS promised_days
    FROM orders o
    JOIN couriers c ON o.courier_id = c.courier_id
    LEFT JOIN order_status_log l ON o.order_id = l.order_id
    WHERE o.final_status = 'DELIVERED'
    GROUP BY o.order_id, c.courier_name, o.expected_delivery, o.order_date
)
SELECT
    courier_name,
    COUNT(*)                                                      AS delivered_orders,
    ROUND(AVG(DATEDIFF(actual_delivery, promised_delivery)), 1)   AS avg_delay_vs_promise,
    SUM(actual_delivery > promised_delivery)                      AS late_deliveries
FROM delivery_times
GROUP BY courier_name
ORDER BY avg_delay_vs_promise DESC;


-- ─────────────────────────────────────────────
-- 6. ORDER STATUS TIMELINE  (Window Functions)
--    Time between each status change per order
-- ─────────────────────────────────────────────
SELECT
    order_id,
    status,
    status_time,
    LAG(status_time)  OVER (PARTITION BY order_id ORDER BY status_time) AS prev_status_time,
    ROUND(
        TIMESTAMPDIFF(HOUR,
            LAG(status_time) OVER (PARTITION BY order_id ORDER BY status_time),
            status_time
        ) / 24.0, 1
    ) AS days_since_prev_status
FROM order_status_log
ORDER BY order_id, status_time;


-- ─────────────────────────────────────────────
-- 7. TOP RTO REASONS FROM STATUS LOG
-- ─────────────────────────────────────────────
SELECT
    remarks,
    COUNT(*) AS occurrences
FROM order_status_log
WHERE status = 'RTO_INITIATED'
  AND remarks IS NOT NULL
GROUP BY remarks
ORDER BY occurrences DESC;


-- ─────────────────────────────────────────────
-- 8. COD vs PREPAID — STATE-LEVEL BREAKDOWN
--    Highlights regional COD risk
-- ─────────────────────────────────────────────
SELECT
    customer_state,
    payment_type,
    COUNT(*)                                                AS orders,
    SUM(final_status = 'RTO')                               AS rto_count,
    ROUND(SUM(final_status = 'RTO') * 100.0 / COUNT(*), 2) AS rto_pct
FROM orders
GROUP BY customer_state, payment_type
ORDER BY customer_state, payment_type;
